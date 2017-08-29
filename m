From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trezor-agent: 0.9.0 -> 0.9.2
Date: Tue, 29 Aug 2017 07:47:06 +0000
Message-ID: <28656.rc135716095@nixpkgs.nixlore.dev>
In-Reply-To: <28656.patch.ef5a485a03f2@nixpkgs.nixlore.dev>
References: <28656@nixpkgs.nixlore.dev> <28656.patch.ef5a485a03f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28656#discussion_r135716095
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -27603,23 +27603,25 @@ EOF
>    trezor_agent = buildPythonPackage rec{
>      name = "${pname}-${version}";
>      pname = "trezor_agent";
> -    version = "0.9.0";
> +    version = "v0.9.2";

if you need the `v` you can add it to `rev`. It shouldn't be here because this is part of the name.
