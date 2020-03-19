From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Thu, 19 Mar 2020 21:47:32 +0000
Message-ID: <82920.rc395338337@nixpkgs.nixlore.dev>
In-Reply-To: <82920.patch.8e8a3d7e12fa@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.patch.8e8a3d7e12fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r395338337
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/jitsi-meet.nix b/nixos/tests/jitsi-meet.nix
> @@ -0,0 +1,49 @@
> +import ./make-test-python.nix {
> +  name = "jitsi-meet";
> +  meta = with pkgs.stdenv.lib.maintainers; {

`pkgs` is not available here.
