From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (Installation media) Bootloader artwork refresh
Date: Thu, 02 Aug 2018 01:10:24 +0000
Message-ID: <33686.c409773012@nixpkgs.nixlore.dev>
In-Reply-To: <33686@nixpkgs.nixlore.dev>
References: <33686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33686#issuecomment-409773012
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a [feeling](https://discourse.nixos.org/t/nixos-18-09-jellyfish-to-be-forked-off-in-a-month/596) that we'll see this merged for 18.09.

As for artwork on your installed system, it's 100% out of scope from this PR, but in-scope for a project I had in mind. I'd like to review the whole bootloader architecture of NixOS so it can be re-used for the installer images as-is. Right now it's an entirely separate codebase that is used for the installer images.

Unifying both codebases would reduce duplicate effort into implementing features. Once unified, support for grub themes would be added globally.
