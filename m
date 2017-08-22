From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Nix minimal version: 1.10 -> 1.11
Date: Tue, 22 Aug 2017 08:42:27 +0000
Message-ID: <28458.c323959880@nixpkgs.nixlore.dev>
In-Reply-To: <28458@nixpkgs.nixlore.dev>
References: <28458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28458#issuecomment-323959880
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should *not* be backported to 17.03 because we shouldn't introduce breaking changes (i.e. Nixpkgs suddenly failing to evaluate on an older version of Nix) on a stable branch.
