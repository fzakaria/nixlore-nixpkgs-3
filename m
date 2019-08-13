From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] seadrive-gui: init at 1.0.7, seadrive-daemon: init at 1.0.7
Date: Tue, 13 Aug 2019 03:11:37 +0000
Message-ID: <66540.rc313205304@nixpkgs.nixlore.dev>
In-Reply-To: <66540.rc313125073@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev> <66540.rc313125073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540#discussion_r313205304
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/seadrive-daemon/lib/libevent_2_0/default.nix b/pkgs/applications/networking/seadrive-daemon/lib/libevent_2_0/default.nix
> @@ -0,0 +1,59 @@
> +{ stdenv, fetchurl, openssl, findutils }:
> +
> +let version = "2.0.22"; in
> +stdenv.mkDerivation {
> +  name = "libevent-${version}";

Updated. `pname` and `version` specified in rec set and `name` removed.
