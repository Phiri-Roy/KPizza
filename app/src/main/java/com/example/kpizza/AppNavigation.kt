package com.example.kpizza

import androidx.compose.runtime.Composable
import androidx.lifecycle.viewmodel.compose.viewModel
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.compose.rememberNavController
import com.example.kpizza.ui.screen.CartScreen
import com.example.kpizza.ui.screen.CheckoutScreen
import com.example.kpizza.ui.screen.HomeScreen
import com.example.kpizza.ui.screen.ImageSplashScreen
import com.example.kpizza.ui.screen.SplashScreen
import com.example.kpizza.viewmodel.CartViewModel

@Composable
fun AppNavigation() {
    val navController = rememberNavController()
    val cartViewModel: CartViewModel = viewModel()

    NavHost(navController = navController, startDestination = "image_splash") {
        composable("image_splash") {
            ImageSplashScreen(navController)
        }
        composable("splash") {
            SplashScreen(navController)
        }
        composable("home") {
            HomeScreen(navController, cartViewModel)
        }
        composable("cart") {
            CartScreen(navController, cartViewModel)
        }
        composable("checkout") {
            CheckoutScreen(navController, cartViewModel)
        }
    }
}
