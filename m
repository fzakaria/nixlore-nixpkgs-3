From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchShebangs: rewrite ".../bin/env python" to /nix/store/.../python
Date: Tue, 03 Dec 2013 16:07:03 +0000
Message-ID: <1302.c29722719@nixpkgs.nixlore.dev>
In-Reply-To: <1302@nixpkgs.nixlore.dev>
References: <1302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1302#issuecomment-29722719
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed the fix to stdenv-updates (bring back the `|| true`). I really wish I could have amended that commit :-)
