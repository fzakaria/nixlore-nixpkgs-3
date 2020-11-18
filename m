From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Wed, 18 Nov 2020 22:11:50 +0000
Message-ID: <64319.rc526457168@nixpkgs.nixlore.dev>
In-Reply-To: <64319.rc526454425@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.rc526454425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r526457168
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
> @@ -73,10 +73,10 @@ let
>    flags = [
>      "-nostdinc"
>      "-nostdinc++"
> -    "-I" "${gcc-unwrapped}/include/c++/${gcc-unwrapped.version}"

Done
