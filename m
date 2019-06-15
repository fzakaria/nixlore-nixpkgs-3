From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: Always include /run/opengl-driver(-32)/share in search path.
Date: Sat, 15 Jun 2019 09:07:44 +0000
Message-ID: <62869.rc294040453@nixpkgs.nixlore.dev>
In-Reply-To: <62869.rc291851687@nixpkgs.nixlore.dev>
References: <62869@nixpkgs.nixlore.dev> <62869.rc291851687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62869#discussion_r294040453
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vulkan-loader/system-search-path.patch b/pkgs/development/libraries/vulkan-loader/system-search-path.patch
> @@ -0,0 +1,45 @@
> +diff --git a/CMakeLists.txt b/CMakeLists.txt

Submitted PR: https://github.com/KhronosGroup/Vulkan-Loader/pull/195
