From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] gitlab: 11.10.4 -> 11.11.3
Date: Tue, 25 Jun 2019 14:28:57 +0000
Message-ID: <63056.c505470633@nixpkgs.nixlore.dev>
In-Reply-To: <63056@nixpkgs.nixlore.dev>
References: <63056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63056#issuecomment-505470633
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My wild guess would be that the `ar` line became too long - we could eventually tweak grpc's Makefile to pass relative paths to `ar` - but as I said, that's just a wild guess.
