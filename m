From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iasl: 20180313 -> 20180508
Date: Sat, 19 May 2018 08:44:17 +0000
Message-ID: <40613.c390390217@nixpkgs.nixlore.dev>
In-Reply-To: <40613@nixpkgs.nixlore.dev>
References: <40613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40613#issuecomment-390390217
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `xen` and `virtualbox`: https://hydra.nixos.org/eval/1457705#tabs-now-fail

Reverted in bd6a3b2160e9d7a0b1f2764df04b44db8e97922b
