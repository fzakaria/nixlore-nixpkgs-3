From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: enable parallel building
Date: Sat, 21 Apr 2018 10:13:46 +0000
Message-ID: <39251.rc183206350@nixpkgs.nixlore.dev>
In-Reply-To: <39251.patch.01a4d957dd46@nixpkgs.nixlore.dev>
References: <39251@nixpkgs.nixlore.dev> <39251.patch.01a4d957dd46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39251#discussion_r183206350
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -71,8 +71,7 @@ let
>  
>      makeFlags = [ "MANDIR=$(man)/share/man" ];
>  
> -    # Parallel building is broken in OpenSSL.

Do you think this issue has been resolved?
