From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Tue, 12 Jun 2018 20:15:12 +0000
Message-ID: <41894.rc194873957@nixpkgs.nixlore.dev>
In-Reply-To: <41894@nixpkgs.nixlore.dev>
References: <41894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41894#discussion_r194873957
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ftfy/default.nix b/pkgs/development/python-modules/ftfy/default.nix
> @@ -11,7 +11,7 @@
>  buildPythonPackage rec {
>    pname = "ftfy";
>  
> -  version = "4.4.3";
> +  version = "5.4.0";
>    # ftfy v5 only supports python3. Since at the moment the only

Does the comment still apply?
