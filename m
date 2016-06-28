From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifdef: 2.6 -> 2.11
Date: Tue, 28 Jun 2016 15:27:23 +0000
Message-ID: <16507.c229085065@nixpkgs.nixlore.dev>
In-Reply-To: <16507@nixpkgs.nixlore.dev>
References: <16507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16507#issuecomment-229085065
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've still got some issues with this new version of unifdef: http://hydra.nixos.org/build/37155426/nixlog/1. It looks like it's needed for the Darwin bootstrap tools.

I can't tell what's changed from the last version but it looks like it breaks some of Apple's scripts.
