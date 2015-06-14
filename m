From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findutils: disable test_canonicalize as it fails when user doesn't have permission to list all TMPDIR's parent directories
Date: Sun, 14 Jun 2015 14:38:12 +0000
Message-ID: <8324.c111835660@nixpkgs.nixlore.dev>
In-Reply-To: <8324@nixpkgs.nixlore.dev>
References: <8324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8324#issuecomment-111835660
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I did read it and re-read it now. I meant to express that setting an "executable" `TMPDIR` seems the preferred solution. Requiring upstream to "fix" their test suite feels ridiculous to me.
