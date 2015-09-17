From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Install NixOS on Hyper-v
Date: Thu, 17 Sep 2015 08:52:37 +0000
Message-ID: <9899.c141012317@nixpkgs.nixlore.dev>
In-Reply-To: <9899@nixpkgs.nixlore.dev>
References: <9899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9899#issuecomment-141012317
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be up to date and fixed up. Let me know if it works. You should be able to build an iso after checking out the codebase using
`nix-build nixos/release.nix -A iso_minimal_new_kernel.x86_64-linux`
