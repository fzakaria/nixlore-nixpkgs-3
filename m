From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replay Qt 5.12.3 version bump
Date: Sun, 25 Aug 2019 16:22:42 +0000
Message-ID: <66266.c524643149@nixpkgs.nixlore.dev>
In-Reply-To: <66266@nixpkgs.nixlore.dev>
References: <66266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66266#issuecomment-524643149
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, I see several Qt apps [now fail to build](https://hydra.nixos.org/eval/1538653?compare=1538611#tabs-now-fail) with "incomplete type" messages.  I assume it's just some header reorganization and adding includes will fix that relatively easily, as this PR was just a patch-number bump.
