From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild / install-grub.pl broken in current master (may break upgrading between major NixOS releases)
Date: Tue, 23 Sep 2014 17:22:41 +0000
Message-ID: <4236.c56556600@nixpkgs.nixlore.dev>
In-Reply-To: <4236@nixpkgs.nixlore.dev>
References: <4236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4236#issuecomment-56556600
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error persists, even in the latest master 574c2dd3a028865e2042b43b0422c9501f3b9154. I'll try to do  a git-bisect to find out what broke it.
