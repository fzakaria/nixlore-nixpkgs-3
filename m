From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade default gcc to 7.x
Date: Thu, 16 Nov 2017 14:59:49 +0000
Message-ID: <27794.c344948351@nixpkgs.nixlore.dev>
In-Reply-To: <27794@nixpkgs.nixlore.dev>
References: <27794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27794#issuecomment-344948351
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra has a "Compare to" feature that shows regressions between jobsets. Unfortunately it doesn't work here because the gcc-7 jobset is in the wrong project (it should be in nixpkgs rather than nixos).
