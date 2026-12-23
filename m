From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blood: add git to PATH
Date: Wed, 23 Dec 2026 09:36:44 +0000
Message-ID: <606226.r6476682744@nixpkgs.nixlore.dev>
In-Reply-To: <606226@nixpkgs.nixlore.dev>
References: <606226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606226#pullrequestreview-6476682744
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good.

nit: maybe rename `toolchainPath` to `runtimePath` since `git` is not really *part* of the toolchain

Reviewed-by: drawbu <drawbu@users.noreply.github.com>
