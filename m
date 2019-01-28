From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fix firefox sync-server
Date: Mon, 28 Jan 2019 15:51:39 +0000
Message-ID: <54739.rc251473977@nixpkgs.nixlore.dev>
In-Reply-To: <54739.rc251312778@nixpkgs.nixlore.dev>
References: <54739@nixpkgs.nixlore.dev> <54739.rc251312778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54739#discussion_r251473977
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/syncserver/default.nix b/pkgs/development/python-modules/syncserver/default.nix
> @@ -16,18 +17,26 @@
>  
>  buildPythonPackage rec {

I'm sorry I'm confused. What should I move where ? Where to I use `packageOverrides` ? on `cornice` in each of the three modules that need version 0.17 ? what difference would using `buildPythonApplication` make ?
If you could either propose some changes or make a PR that would be super helpful and I'd be happy to test it.
