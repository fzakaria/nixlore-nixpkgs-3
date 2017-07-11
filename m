From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Store one package per line in nix-support/propagated-*
Date: Tue, 11 Jul 2017 18:20:39 +0000
Message-ID: <27284.c314529786@nixpkgs.nixlore.dev>
In-Reply-To: <27284@nixpkgs.nixlore.dev>
References: <27284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27284#issuecomment-314529786
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems fine to me, though I don't see a huge advantage - these files are not intended for human consumption so the readability is not really important, and as @dezgeg mentioned, whitespace is unlikely to ever work well (also this solution wouldn't support newlines in filenames).
