From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siyuan: 3.8.2 -> 3.8.12
Date: Sat, 26 Dec 2026 03:05:20 +0000
Message-ID: <576868.c8083104023@nixpkgs.nixlore.dev>
In-Reply-To: <576868@nixpkgs.nixlore.dev>
References: <576868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576868#issuecomment-8083104023
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this one in favor of #607257, which updates siyuan to 3.9.1. I'm
stepping back from pushing this branch; @zxkmm sent the new PR and I'll review
it myself.

The packaging work here (pnpm 12, Electron, OCR asset prefetching, pandoc
symlink, wrapper fix) stays available on `mtul0729:pr/siyuan-3.8.8` if it's
useful for the new PR.
