From: "butterflya" <butterflya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS install-grub.pl script doesn't handle GPT bios boot partition
Date: Sun, 19 Mar 2017 19:59:30 +0000
Message-ID: <24065.c287643023@nixpkgs.nixlore.dev>
In-Reply-To: <24065@nixpkgs.nixlore.dev>
References: <24065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24065#issuecomment-287643023
X-GitHub-Login: butterflya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The installation instructions for NixOS (don't know about `nixos-in-place`) are flawed in my experience in the sense that it doesn't take into account device naming semantics on Linux. 

I'd say that should be the first problem that needs to be fixed; afterwards more advanced usecases, like the one you are describing could be resolved.
