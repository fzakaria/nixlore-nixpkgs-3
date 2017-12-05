From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] callCabal2nix: Don't rebuild unchanged cabal file (Fixed #23880)
Date: Tue, 05 Dec 2017 20:02:39 +0000
Message-ID: <30751.c349423973@nixpkgs.nixlore.dev>
In-Reply-To: <30751@nixpkgs.nixlore.dev>
References: <30751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30751#issuecomment-349423973
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The typical hack is to make some random change in the hash.
