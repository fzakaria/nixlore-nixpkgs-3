From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fails to install nixos, cannot open `/nix/store/sm50zmhh42piya38afcq1cqq19mmdr10-xorg-server-1.18.4/share/X11/xkb/compiled/kdecache-root': Permission denied at /nix/store/9g4wc31j7a2xp22xpgwr0qssfxahxdzl-builder.pl line 58
Date: Sat, 03 Dec 2016 02:23:41 +0000
Message-ID: <20878.c264609298@nixpkgs.nixlore.dev>
In-Reply-To: <20878@nixpkgs.nixlore.dev>
References: <20878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20878#issuecomment-264609298
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a known issue https://github.com/NixOS/nixpkgs/issues/19673 with a few proposed fixes but it doesn't look like there is a PR for the fix anywhere
