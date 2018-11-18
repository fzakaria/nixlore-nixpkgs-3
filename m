From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: fix regex for separating lib and bin
Date: Sun, 18 Nov 2018 14:03:04 +0000
Message-ID: <48020.c439695187@nixpkgs.nixlore.dev>
In-Reply-To: <48020@nixpkgs.nixlore.dev>
References: <48020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48020#issuecomment-439695187
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correction: the commit is in `nixos-18.09`, but it got reverted in 3d63c05ddf6c4a19a04aed70a5d02adcfb3c7645.

@FRidh could you elaborate on what kind of failures occured after the merge? I wonder wether they correspond to this PR. Maybe, the stuff affected by this PR was already built by Hydra and we can cherry-pick it safely on `release-18.09`?
