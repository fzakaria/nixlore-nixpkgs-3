From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stage-1: fix predictable interface names in initrd
Date: Sat, 08 Feb 2020 16:02:37 +0000
Message-ID: <79532.c583749806@nixpkgs.nixlore.dev>
In-Reply-To: <79532@nixpkgs.nixlore.dev>
References: <79532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79532#issuecomment-583749806
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the Discourse thread if anybody wants to test these changes on an existing machine with 19.09:

> I’ve cherry-picked the commits on top of the current release-19.09 branch and checked that the relevant tests still pass. Pushed to https://github.com/NixOS/nixpkgs/tree/fix-predictable-ifnames-in-initrd-19.09 so you could test with `nixpkgs=https://github.com/NixOS/nixpkgs/archive/fix-predictable-ifnames-in-initrd-19.09.tar.gz` in your NIX_PATH.
