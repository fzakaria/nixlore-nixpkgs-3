From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/screen: add `pkgs.screen` to the system closure
Date: Sat, 23 Jun 2018 05:40:54 +0000
Message-ID: <42410.r131385734@nixpkgs.nixlore.dev>
In-Reply-To: <42410@nixpkgs.nixlore.dev>
References: <42410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42410#pullrequestreview-131385734
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Good catch! :+1: 

This should probably have done a long time ago.

One small (optional?) nitpick:

Since this "issue" was introduced in 2013 and people that use the `programs.screen` option must have added `screen` to their system package set manually. Having a note in the changelog about this would be nice so people can cleanup on the next update/release when they (should) go through the changes listed there.

Reviewed-by: andir <andir@users.noreply.github.com>
