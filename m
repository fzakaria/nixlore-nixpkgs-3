From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Thu, 21 Jun 2018 06:50:25 +0000
Message-ID: <41894.rc197026853@nixpkgs.nixlore.dev>
In-Reply-To: <41894.rc195116666@nixpkgs.nixlore.dev>
References: <41894@nixpkgs.nixlore.dev> <41894.rc195116666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41894#discussion_r197026853
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notebook/default.nix b/pkgs/development/python-modules/notebook/default.nix
> @@ -24,11 +24,11 @@
>  
>  buildPythonPackage rec {
>    pname = "notebook";
> -  version = "5.4.1";
> +  version = "5.5.0";

I don't think we should test selenium at all - those tests are too brittle in my experience, the whole test suite could be deleted before building: https://github.com/jupyter/notebook/tree/ebe01762eb3e93b2c3f525eceb27ca6dd9611000/notebook/tests/selenium
