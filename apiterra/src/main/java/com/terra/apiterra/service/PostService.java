package com.terra.apiterra.service;

import com.terra.apiterra.client.JsonPlaceholderClient;
import com.terra.apiterra.dto.PostResponse;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class PostService {

    private final JsonPlaceholderClient client;

    public PostService(JsonPlaceholderClient client) {
        this.client = client;
    }

    public List<PostResponse> findAll() {
        return client.getPosts();
    }
}