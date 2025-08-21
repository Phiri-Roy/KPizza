package com.example.kpizza.viewmodel

import androidx.compose.runtime.mutableStateOf
import androidx.lifecycle.ViewModel
import com.example.kpizza.model.CartItem
import com.example.kpizza.model.Pizza
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow

class CartViewModel : ViewModel() {
    private val _cartItems = MutableStateFlow<List<CartItem>>(emptyList()) 
    val cartItems: StateFlow<List<CartItem>> = _cartItems

    fun addToCart(pizza: Pizza) {
        val currentList = _cartItems.value.toMutableList()
        val existingItem = currentList.find { it.pizza.id == pizza.id }

        if (existingItem != null) {
            existingItem.quantity++
        } else {
            currentList.add(CartItem(pizza, 1))
        }
        _cartItems.value = currentList
    }

    fun removeFromCart(cartItem: CartItem) {
        val currentList = _cartItems.value.toMutableList()
        currentList.remove(cartItem)
        _cartItems.value = currentList
    }

    fun increaseQuantity(cartItem: CartItem) {
        val currentList = _cartItems.value.toMutableList()
        val index = currentList.indexOf(cartItem)
        if (index != -1) {
            val updatedItem = cartItem.copy(quantity = cartItem.quantity + 1)
            currentList[index] = updatedItem
            _cartItems.value = currentList
        }
    }

    fun decreaseQuantity(cartItem: CartItem) {
        val currentList = _cartItems.value.toMutableList()
        val index = currentList.indexOf(cartItem)
        if (index != -1) {
            if (cartItem.quantity > 1) {
                val updatedItem = cartItem.copy(quantity = cartItem.quantity - 1)
                currentList[index] = updatedItem
            } else {
                currentList.removeAt(index)
            }
            _cartItems.value = currentList
        }
    }

    fun clearCart() {
        _cartItems.value = emptyList()
    }

    fun getTotalPrice(): Double {
        return _cartItems.value.sumOf { it.pizza.price * it.quantity }
    }

    fun getCartSize(): Int {
        return _cartItems.value.sumOf { it.quantity }
    }
}
