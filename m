From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma display manager in configuration.nix crashes some applications
Date: Mon, 10 Jul 2017 05:56:55 +0000
Message-ID: <26837.c314012681@nixpkgs.nixlore.dev>
In-Reply-To: <26837@nixpkgs.nixlore.dev>
References: <26837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26837#issuecomment-314012681
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have noticed this on recent unstable as well but it's most of the KDE applications that are crashing if I try ```nixos-rebuild test``` inside a running KDE session. I'll try to find the last good revision.

@ttuegel, any thoughts?
