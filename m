From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/openstack-image: add stdenv to image for nixos-rebuild
Date: Mon, 03 Feb 2020 17:00:00 +0000
Message-ID: <79141.c581513412@nixpkgs.nixlore.dev>
In-Reply-To: <79141@nixpkgs.nixlore.dev>
References: <79141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79141#issuecomment-581513412
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thefloweringash can you uncomment `openstack-image-userdata` from `all-tests.nix` and see if it works now?
