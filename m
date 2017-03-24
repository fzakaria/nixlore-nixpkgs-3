From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Nix, Hydra: bump to 2017-03-21
Date: Fri, 24 Mar 2017 11:03:08 +0000
Message-ID: <24277.c288993652@nixpkgs.nixlore.dev>
In-Reply-To: <24277@nixpkgs.nixlore.dev>
References: <24277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24277#issuecomment-288993652
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add to this: `1.12-pre...` comes before `1.12` in `nix-env` version comparisons, while `1.12.2017` comes after. So this would break `nix-env -u`.
