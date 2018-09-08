From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chessx: fix build
Date: Sat, 08 Sep 2018 10:33:42 +0000
Message-ID: <46359.c419630962@nixpkgs.nixlore.dev>
In-Reply-To: <46359@nixpkgs.nixlore.dev>
References: <46359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46359#issuecomment-419630962
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While you're at it, can you please limit this to `platforms.linux`. Since the `platforms` attribute was missing Hydra only built it on `x86_64-linux` only, so we can ignore darwin for now.
