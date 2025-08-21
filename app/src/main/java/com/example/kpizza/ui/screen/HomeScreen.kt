package com.example.kpizza.ui.screen

import androidx.compose.foundation.Image
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.grid.GridCells
import androidx.compose.foundation.lazy.grid.LazyVerticalGrid
import androidx.compose.foundation.lazy.grid.items
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.ShoppingCart
import androidx.compose.material3.*
import androidx.compose.runtime.Composable
import androidx.compose.runtime.collectAsState
import androidx.compose.runtime.getValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.navigation.NavController
import com.example.kpizza.R
import com.example.kpizza.model.Pizza
import com.example.kpizza.viewmodel.CartViewModel

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun HomeScreen(navController: NavController, cartViewModel: CartViewModel) {
    val pizzas = getPizzaList()
    val cartSize by cartViewModel.cartItems.collectAsState()

    Scaffold(
        topBar = {
            TopAppBar(
                title = { Text("KPizza") },
                actions = {
                    Box(modifier = Modifier.padding(end = 16.dp)) {
                        BadgedBox(
                            badge = {
                                if (cartSize.isNotEmpty()) {
                                    Badge(modifier = Modifier.padding(top = 8.dp)) { Text(cartViewModel.getCartSize().toString()) }
                                }
                            }
                        ) {
                            IconButton(onClick = { navController.navigate("cart") }) {
                                Icon(Icons.Default.ShoppingCart, contentDescription = "Cart")
                            }
                        }
                    }
                },
                colors = TopAppBarDefaults.smallTopAppBarColors(
                    containerColor = MaterialTheme.colorScheme.primary,
                    titleContentColor = Color.White,
                    actionIconContentColor = Color.White
                )
            )
        }
    ) { paddingValues ->
        LazyVerticalGrid(
            columns = GridCells.Fixed(2),
            contentPadding = paddingValues,
            modifier = Modifier.padding(8.dp)
        ) {
            items(pizzas) { pizza ->
                PizzaCard(pizza = pizza, onAddToCart = { cartViewModel.addToCart(pizza) })
            }
        }
    }
}

@Composable
fun PizzaCard(pizza: Pizza, onAddToCart: () -> Unit) {
    Card(
        modifier = Modifier
            .padding(8.dp)
            .fillMaxWidth()
            .height(280.dp)
            .clickable { onAddToCart() },
        elevation = CardDefaults.cardElevation(defaultElevation = 4.dp)
    ) {
        Column(
            modifier = Modifier.padding(8.dp),
            horizontalAlignment = Alignment.CenterHorizontally
        ) {
            Image(
                painter = painterResource(id = pizza.imageRes),
                contentDescription = pizza.name,
                modifier = Modifier
                    .height(120.dp)
                    .fillMaxWidth(),
                contentScale = ContentScale.Crop
            )
            Spacer(modifier = Modifier.height(8.dp))
            Text(text = pizza.name, fontWeight = FontWeight.Bold, fontSize = 16.sp)
            Text(text = pizza.description, fontSize = 12.sp, color = Color.Gray)
            Text(text = "$${pizza.price}", fontWeight = FontWeight.Bold, color = MaterialTheme.colorScheme.primary)
            Spacer(modifier = Modifier.height(8.dp))
            Button(onClick = { onAddToCart() }) {
                Text("Add to Cart")
            }
        }
    }
}

fun getPizzaList(): List<Pizza> {
    return listOf(
        Pizza(1, "Margherita", "Classic cheese and tomato", 8.99, R.drawable.margherita),
        Pizza(2, "Pepperoni", "Spicy pepperoni slices", 10.99, R.drawable.pepperoni),
        Pizza(3, "Vegetarian", "Mixed vegetables", 9.99, R.drawable.vegetarian),
        Pizza(4, "Hawaiian", "Pineapple and ham", 11.99, R.drawable.hawaiian),
        Pizza(5, "BBQ Chicken", "Chicken with BBQ sauce", 12.99, R.drawable.bbq_chicken),
        Pizza(6, "Meat Lovers", "All the meats", 13.99, R.drawable.meat_lovers)
    )
}
