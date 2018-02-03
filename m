From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python CAN support
Date: Sat, 03 Feb 2018 06:34:10 +0000
Message-ID: <34473.c362784849@nixpkgs.nixlore.dev>
In-Reply-To: <34473@nixpkgs.nixlore.dev>
References: <34473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34473#issuecomment-362784849
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had to disable doCheck in `canopen` now, rest looks fine, I would let `canmatrix` run its test even if they only ouput diffs if they ever decide to return exit code according to that.
