From: "multun" <multun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny: init at 0.5.1
Date: Fri, 03 Jan 2020 10:57:46 +0000
Message-ID: <76868.rc362771447@nixpkgs.nixlore.dev>
In-Reply-To: <76868.patch.cb132f981f9c@nixpkgs.nixlore.dev>
References: <76868@nixpkgs.nixlore.dev> <76868.patch.cb132f981f9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76868#discussion_r362771447
X-GitHub-Login: multun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/tiny/default.nix b/pkgs/applications/networking/irc/tiny/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, rustPlatform, fetchpatch, fetchFromGitHub
> +, pkg-config, dbus, openssl }:

would you mind using this format instead?
```nix
{ stdenv
, rustPlatform
, fetchpatch
, fetchFromGitHub
, pkg-config
, dbus
, openssl
}:
```
it makes patches more readable
