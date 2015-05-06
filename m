From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: Fix EFI-only installation
Date: Wed, 06 May 2015 03:55:03 +0000
Message-ID: <7643.c99313435@nixpkgs.nixlore.dev>
In-Reply-To: <7643@nixpkgs.nixlore.dev>
References: <7643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7643#issuecomment-99313435
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wkennington: `devices` is only used in install-grub.pl when checking if grub's configuration state has changed and when doing grub-bios installation, so this shouldn't have any unexpected effects. That said, probably the option description(s) should be updated to reflect that it's only really used for/required by BIOS installations, not EFI ones.
