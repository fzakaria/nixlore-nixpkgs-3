From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS module renames break expected failure upon setting nonexistent options
Date: Tue, 28 Aug 2018 11:59:38 +0000
Message-ID: <36590.c416557792@nixpkgs.nixlore.dev>
In-Reply-To: <36590@nixpkgs.nixlore.dev>
References: <36590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36590#issuecomment-416557792
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is quite a big deal. Now was the second time for me that I spent at least an hour digging everywhere and coming to the conclusion that docker should be enabled with `virtualization.docker.enable` until I realized the spelling mistake.
We really need to do something about this!

The problem is not only that this option is ignored but because I have been developing with QEMU and other virtualization packages that all lie under `pkgs/{tools,applications}/virtualization/` I expected the module options to be spelled the same.
