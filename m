From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] plemora: init at 1.0.0
Date: Thu, 25 Jul 2019 14:24:58 +0000
Message-ID: <63930.c515065017@nixpkgs.nixlore.dev>
In-Reply-To: <63930@nixpkgs.nixlore.dev>
References: <63930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63930#issuecomment-515065017
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No progress can be made here until dependencies are updated, the first would seem to be Pheonix, `beamPackages.phoenix_1_0_4` is two or three years out of date. Updating that requires regenerating `beam-modules/hex-packages.nix`, which requires updating `hex2nix`, which uses Erlang modules that have been deprecated and removed.

@gleber @ericbmerritt ?
