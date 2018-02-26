From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/ceph: Add a service module that enables the configuration of ceph through nixos
Date: Mon, 26 Feb 2018 21:37:38 +0000
Message-ID: <35299.rc170744010@nixpkgs.nixlore.dev>
In-Reply-To: <35299.rc170712736@nixpkgs.nixlore.dev>
References: <35299@nixpkgs.nixlore.dev> <35299.rc170712736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35299#discussion_r170744010
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ceph.nix b/nixos/tests/ceph.nix
> @@ -0,0 +1,147 @@
> +{ system ? builtins.currentSystem }:
> +
> +with import ../lib/testing.nix { inherit system; };

I've added myself to the maintainers list, at L145, I should probably restructure the test after that mesos test, I just did it this way because I used networking.nix as a template.
