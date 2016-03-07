From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jwm: 2.2.2 -> 1406
Date: Mon, 07 Mar 2016 21:35:21 +0000
Message-ID: <13739.c193464407@nixpkgs.nixlore.dev>
In-Reply-To: <13739@nixpkgs.nixlore.dev>
References: <13739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13739#issuecomment-193464407
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@romildo The quickest way, I suppose is, to do something like `nixos-rebuild -I nixpkgs=/alt/nixpkgs -I nixos-config=/path/to/configuration-where-jwm-is-enabled.nix build-vm`, which would give you a virtual machine to run. If you're not on NixOS, it becomes slightly more involved as you need to perform the same operations manually.
