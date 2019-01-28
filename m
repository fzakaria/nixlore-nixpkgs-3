From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fix firefox sync-server
Date: Mon, 28 Jan 2019 15:58:04 +0000
Message-ID: <54739.rc251477052@nixpkgs.nixlore.dev>
In-Reply-To: <54739.rc251312778@nixpkgs.nixlore.dev>
References: <54739@nixpkgs.nixlore.dev> <54739.rc251312778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54739#discussion_r251477052
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/syncserver/default.nix b/pkgs/development/python-modules/syncserver/default.nix
> @@ -16,18 +17,26 @@
>  
>  buildPythonPackage rec {

I need to change the cornice version on the three modules, otherwise I get a conflict
