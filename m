From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libiconv: Just include the iconv headers
Date: Sun, 18 Dec 2016 19:24:00 +0000
Message-ID: <19919.rc92948601@nixpkgs.nixlore.dev>
In-Reply-To: <19919.rc92945404@nixpkgs.nixlore.dev>
References: <19919@nixpkgs.nixlore.dev> <19919.rc92945404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19919#discussion_r92948601
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7937,10 +7937,18 @@ in
>      (if crossSystem.libc == "glibc" then libcCross

No reason except lack of time/need on my part.
