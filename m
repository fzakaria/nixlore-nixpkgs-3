From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boehm-gc: remove libatomic_ops, guile: 2.2.3 -> 2.2.4
Date: Sat, 08 Jun 2019 02:50:49 +0000
Message-ID: <62850.rc291792047@nixpkgs.nixlore.dev>
In-Reply-To: <62850.rc291791973@nixpkgs.nixlore.dev>
References: <62850@nixpkgs.nixlore.dev> <62850.rc291791973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62850#discussion_r291792047
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/default.nix b/pkgs/development/interpreters/guile/default.nix
> @@ -42,7 +42,6 @@
>  
>    patches = [
>      ./eai_system.patch
> -    ./riscv.patch

No, it is used by guile 2.0.
