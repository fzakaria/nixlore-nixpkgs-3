From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] FIDO2 luks support
Date: Thu, 16 Jan 2020 13:49:31 +0000
Message-ID: <77826.c575159389@nixpkgs.nixlore.dev>
In-Reply-To: <77826@nixpkgs.nixlore.dev>
References: <77826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77826#issuecomment-575159389
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@1000101  To test it, follow the documentation to create your credentials and configure your system then run ```nixos-rebuild switch -I nixpkgs=https://github.com/mmahut/nixpkgs/archive/fido2luks.tar.gz```.
