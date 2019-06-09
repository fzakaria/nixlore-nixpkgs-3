From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: Always include /run/opengl-driver(-32)/share in search path.
Date: Sun, 09 Jun 2019 21:47:05 +0000
Message-ID: <62869.rc291851687@nixpkgs.nixlore.dev>
In-Reply-To: <62869.patch.bc96146e75fb@nixpkgs.nixlore.dev>
References: <62869@nixpkgs.nixlore.dev> <62869.patch.bc96146e75fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62869#discussion_r291851687
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vulkan-loader/system-search-path.patch b/pkgs/development/libraries/vulkan-loader/system-search-path.patch
> @@ -0,0 +1,45 @@
> +diff --git a/CMakeLists.txt b/CMakeLists.txt

This isn't a requirement for merging, but it would be really nice to get this upstreamed. It seems like something that could get accepted.
