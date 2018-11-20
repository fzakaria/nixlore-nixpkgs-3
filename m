From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uriparser: 0.9.0 backport to 18.09
Date: Tue, 20 Nov 2018 22:17:19 +0000
Message-ID: <49586.c440449206@nixpkgs.nixlore.dev>
In-Reply-To: <49586@nixpkgs.nixlore.dev>
References: <49586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49586#issuecomment-440449206
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit ff43959e75c24535b34e9dec0b381918b7854819 breaks movit (and stuff that depends on it like kdenlive): https://hydra.nixos.org/build/83867621.
