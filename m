From: "jD91mZM2" <jD91mZM2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustc: 1.25.0 -> 1.26.2
Date: Mon, 04 Jun 2018 19:20:07 +0000
Message-ID: <40356.rc192852213@nixpkgs.nixlore.dev>
In-Reply-To: <40356.rc192836910@nixpkgs.nixlore.dev>
References: <40356@nixpkgs.nixlore.dev> <40356.rc192836910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40356#discussion_r192852213
X-GitHub-Login: jD91mZM2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
> @@ -25,11 +25,6 @@ in rec {
>      # So we do the same.
>      # 2. Tests run out of memory for i686
>      doCheck = !stdenv.isAarch64 && !stdenv.isi686;
> -
> -    patches = [

Ah, right. I'll fix this tomorrow. Should I have kept the `grsec` patch by the way? I have no idea what that is.
