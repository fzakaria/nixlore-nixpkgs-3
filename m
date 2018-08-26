From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/install-grub: include child configs in grub menu
Date: Sun, 26 Aug 2018 18:23:28 +0000
Message-ID: <45345.c416058499@nixpkgs.nixlore.dev>
In-Reply-To: <45345@nixpkgs.nixlore.dev>
References: <45345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45345#issuecomment-416058499
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I think the `nixos/tests/installer-child.nix` file was inadvertently replaced with an older revision without the actual tests verifying the child config.

[Here's the diff from the previous revision in case you lost it.](https://gist.github.com/138aef72380518637bd8f16f23af70d9)

[Here's the diff from current state to previous state for that file.](https://gist.github.com/63c54b1656401a0fcf59d0cbe1814a77)

I will continue reviewing the installer child test as it was; when it was actually testing the feature.
