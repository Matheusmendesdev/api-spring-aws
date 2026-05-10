package com.terra.apiterra.dto;

public record PostResponse(
        Long userId,
        Long id,
        String title,
        String body
) {
}
