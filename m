From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustc: 1.25.0 -> 1.26.2
Date: Mon, 04 Jun 2018 23:16:01 +0000
Message-ID: <40356.rc192906762@nixpkgs.nixlore.dev>
In-Reply-To: <40356.rc192836910@nixpkgs.nixlore.dev>
References: <40356@nixpkgs.nixlore.dev> <40356.rc192836910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40356#discussion_r192906762
X-GitHub-Login: Mic92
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

@jD91mZM2 we have removed grsec support in nixos since 17.09. You can drop the patch.
