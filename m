From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "fetchzip and friends: Set "name" to "source" by default"
Date: Tue, 31 Oct 2017 10:42:45 +0000
Message-ID: <31004.c340724704@nixpkgs.nixlore.dev>
In-Reply-To: <31004@nixpkgs.nixlore.dev>
References: <31004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31004#issuecomment-340724704
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think Hydra will discover the failing fetches soon on staging, and we'll have to fix those individual hashes.  Probably hunspell and lua failures from here: https://hydra.nixos.org/eval/1406150?compare=1406145#tabs-now-fail
