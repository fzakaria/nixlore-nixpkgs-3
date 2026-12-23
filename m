From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] litestream: 0.5.19 -> 0.5.21
Date: Wed, 23 Dec 2026 21:28:58 +0000
Message-ID: <602383.r6487229169@nixpkgs.nixlore.dev>
In-Reply-To: <602383@nixpkgs.nixlore.dev>
References: <602383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602383#pullrequestreview-6487229169
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good! The VFS SQLite extension wasn't built anyway, so excluding it is fine. It could be added as a standalone package.

Reviewed-by: cideM <cideM@users.noreply.github.com>
