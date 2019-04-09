From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install NixOS with systemd-boot
Date: Tue, 09 Apr 2019 18:16:46 +0000
Message-ID: <45032.c481371188@nixpkgs.nixlore.dev>
In-Reply-To: <45032@nixpkgs.nixlore.dev>
References: <45032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45032#issuecomment-481371188
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We run [installer tests, also with systemd-boot](https://hydra.nixos.org/job/nixos/release-19.03/nixos.tests.installer.simpleUefiSystemdBoot.x86_64-linux) - so in general I'd say this should work - we also didn't receive a ton of bug reports either.

Can you test whether this is still the case on 19.03?
