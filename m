From: "bobbypriam" <bobbypriam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set man page path correctly
Date: Sun, 07 Jan 2018 04:10:06 +0000
Message-ID: <23601.c355797943@nixpkgs.nixlore.dev>
In-Reply-To: <23601@nixpkgs.nixlore.dev>
References: <23601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23601#issuecomment-355797943
X-GitHub-Login: bobbypriam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rasendubi I'd love to, but I'm not sure where it should go (just starting with nix), from what I'm reading it would seem that I need to put it into `nix-daemon.sh`? Since that's the one that gets sourced in `/etc/profile` instead of `nix.sh`.
