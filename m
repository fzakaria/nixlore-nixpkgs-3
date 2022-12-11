From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: Add option to save passphrases.
Date: Sun, 11 Dec 2022 13:33:28 +0000
Message-ID: <64374.c1345555986@nixpkgs.nixlore.dev>
In-Reply-To: <64374@nixpkgs.nixlore.dev>
References: <64374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64374#issuecomment-1345555986
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know this is stale, but I find myself with a bit of time to try and work through the oldest, non-conflicting issues.

For clarity, why can't you mount this in the initrd phase? Won't putting the key in `/run/initrd-saved-passphrases/` be the equivalent of putting the key on another encrypted drive that's been mounted in initrd? This turns the passphrase into a keyfile.

Is it just another way of doing things that doesn't require a benefit? / What's the benefit?
