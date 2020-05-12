From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: channels do not advance? (e.g. nixos-unstable-small)
Date: Tue, 12 May 2020 00:11:58 +0000
Message-ID: <86922.c627032156@nixpkgs.nixlore.dev>
In-Reply-To: <86922@nixpkgs.nixlore.dev>
References: <86922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86922#issuecomment-627032156
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A workaround for people using a local checkout of nixpkgs is to use the commit id for the most recent completed evaluation instead of the channel name. For unstable as of right now that 683c68232e9.
