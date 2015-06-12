From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add mailnag package
Date: Fri, 12 Jun 2015 15:17:46 +0000
Message-ID: <8279.c111523864@nixpkgs.nixlore.dev>
In-Reply-To: <8279@nixpkgs.nixlore.dev>
References: <8279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8279#issuecomment-111523864
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The whole patching stuff by mailnag definitively works because even in the broken version the variables in `dist_cfg.py` has been replaced (e.g. `'.'` to `/usr/bin`). Only the final fixup phase is missing on this particular file (`/usr/bin` -> `/nix/store/..../bin`)
