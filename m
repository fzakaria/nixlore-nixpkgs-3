From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/openstack-image: add stdenv to image for nixos-rebuild
Date: Mon, 03 Feb 2020 17:05:18 +0000
Message-ID: <79141.c581515855@nixpkgs.nixlore.dev>
In-Reply-To: <79141@nixpkgs.nixlore.dev>
References: <79141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79141#issuecomment-581515855
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thefloweringash wow weird, i tried exactly the same thing before opening my issue and that did not work because the `stdenv` that i added had a different hash than the `stdenv` that the vm wanted to build... but i am happy to see it working now!
