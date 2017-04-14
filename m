From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mastodon
Date: Fri, 14 Apr 2017 21:59:31 +0000
Message-ID: <24600.c294244723@nixpkgs.nixlore.dev>
In-Reply-To: <24600@nixpkgs.nixlore.dev>
References: <24600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24600#issuecomment-294244723
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried running node2nix 1.2.0 on Mastodon master.

> error: ‘buildNodePackage’ at /home/chris/code/mastodon/node-env.nix:198:22 called without required argument ‘version’, at /home/chris/code/mastodon/node-packages.nix:16677:13

Line 16677. Wow. That seems like... a lot of output.
