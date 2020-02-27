From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Baloo file indexer runs at 100% CPU
Date: Thu, 27 Feb 2020 03:01:23 +0000
Message-ID: <81131.c591754571@nixpkgs.nixlore.dev>
In-Reply-To: <81131@nixpkgs.nixlore.dev>
References: <81131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81131#issuecomment-591754571
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's possible it's trying to index the /nix or /tmp directories. I thought that was turned off by defadult though.
