From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/zfs: backport import and encryption handling improvements
Date: Tue, 03 Jul 2018 15:51:19 +0000
Message-ID: <42920.c402205027@nixpkgs.nixlore.dev>
In-Reply-To: <42920@nixpkgs.nixlore.dev>
References: <42920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42920#issuecomment-402205027
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@woffs The test does run, at least; I have it executed as part of my system build scripts, just in case.

What I mean is I'll try to expand it to test the multi-vdev / slow import case that I was trying to fix. And probably encryption as well, because why not.
