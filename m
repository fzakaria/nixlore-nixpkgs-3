From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libiconv: Just include the iconv headers
Date: Sun, 18 Dec 2016 16:56:40 +0000
Message-ID: <19919.rc92945404@nixpkgs.nixlore.dev>
In-Reply-To: <19919.patch.41d894b87f08@nixpkgs.nixlore.dev>
References: <19919@nixpkgs.nixlore.dev> <19919.patch.41d894b87f08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19919#discussion_r92945404
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7937,10 +7937,18 @@ in
>      (if crossSystem.libc == "glibc" then libcCross

Any reason `glibcIconv` isn't also applied to `libcCross`?

CC @DavidEGrayson
