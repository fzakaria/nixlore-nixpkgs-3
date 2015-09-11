From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskjuggler: add 3.5.0, keep 2.4.3
Date: Fri, 11 Sep 2015 03:13:13 +0000
Message-ID: <9672.c139437929@nixpkgs.nixlore.dev>
In-Reply-To: <9672@nixpkgs.nixlore.dev>
References: <9672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9672#issuecomment-139437929
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I've updated the PR:
- tj3man on Ruby 2.0 works as expected.  I see also that the
  Taskjuggler website recommends that version, so I've updated the Nix
  expression correspondingly.
- I've also renamed pkgs.taskjuggler to pkgs.taskjuggler-2, and made
  pkgs.taskjuggler be v3.

Please take a look; thanks.
