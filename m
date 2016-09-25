From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing generated Emacs packages
Date: Sun, 25 Sep 2016 19:27:47 +0000
Message-ID: <18934.c249441221@nixpkgs.nixlore.dev>
In-Reply-To: <18934@nixpkgs.nixlore.dev>
References: <18934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18934#issuecomment-249441221
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would break many configurations. Unfortunately, we don't have a way in Nixpkgs to notify users about package deprecation (#15357). The best we can do right now is announce through the usual channels, primarily the mailing list. This is something [nixos-weekly](https://github.com/NixOS/nixos-weekly) would be good for, but it doesn't seem like that got off the ground.
