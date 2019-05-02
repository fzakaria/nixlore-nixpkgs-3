From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: refactor
Date: Thu, 02 May 2019 04:38:55 +0000
Message-ID: <60664.rc280287469@nixpkgs.nixlore.dev>
In-Reply-To: <60664.patch.a1f6aacba022@nixpkgs.nixlore.dev>
References: <60664@nixpkgs.nixlore.dev> <60664.patch.a1f6aacba022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60664#discussion_r280287469
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/doc/tests/headless-01.nix b/pkgs/tools/security/ghidra/doc/tests/headless-01.nix
> @@ -0,0 +1,26 @@
> +# Expected result:
> +# INFO  HelloWorldScript.scala> Hello world, I'm written in Scala! (GhidraScript)
> +let pkgs = import <nixpkgs> {}; in

same as above.
