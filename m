From: "jD91mZM2" <jD91mZM2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustc: 1.25.0 -> 1.26.2
Date: Fri, 11 May 2018 14:46:57 +0000
Message-ID: <40356.rc187636888@nixpkgs.nixlore.dev>
In-Reply-To: <40356.rc187635497@nixpkgs.nixlore.dev>
References: <40356@nixpkgs.nixlore.dev> <40356.rc187635497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40356#discussion_r187636888
X-GitHub-Login: jD91mZM2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
> @@ -26,10 +26,7 @@ in rec {
>      # 2. Tests run out of memory for i686
>      doCheck = !stdenv.isAarch64 && !stdenv.isi686;
>  
> -    patches = [
> -      ./patches/0001-Disable-fragile-tests-libstd-net-tcp-on-Darwin-Linux.patch

Well, the sources changed. Not sure how to fix them.
