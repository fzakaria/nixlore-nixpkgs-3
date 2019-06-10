From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: Always include /run/opengl-driver(-32)/share in search path.
Date: Mon, 10 Jun 2019 16:53:30 +0000
Message-ID: <62869.rc292095375@nixpkgs.nixlore.dev>
In-Reply-To: <62869.rc291851687@nixpkgs.nixlore.dev>
References: <62869@nixpkgs.nixlore.dev> <62869.rc291851687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62869#discussion_r292095375
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vulkan-loader/system-search-path.patch b/pkgs/development/libraries/vulkan-loader/system-search-path.patch
> @@ -0,0 +1,45 @@
> +diff --git a/CMakeLists.txt b/CMakeLists.txt

Yeah I will submit it, I have lots of things to do :)
