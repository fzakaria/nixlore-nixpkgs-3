From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspicious-looking gc profiles root in NixOS 18.03
Date: Sat, 25 Aug 2018 14:23:30 +0000
Message-ID: <45626.c415972681@nixpkgs.nixlore.dev>
In-Reply-To: <45626@nixpkgs.nixlore.dev>
References: <45626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45626#issuecomment-415972681
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During the installation, did you use `nixos-generate-config --root /mnt` as documented?

If you omitted the `--root /mnt` some paths will incorrectly start with `/mnt`, resulting in a pretty much unusable system. Please paste your generated `/etc/nixos/configuration.nix` and `hardware-configuration.nix` if you still have them.
