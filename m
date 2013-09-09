From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils update to 2.23.2 breaks builds
Date: Mon, 09 Sep 2013 19:25:42 +0000
Message-ID: <909.c24107268@nixpkgs.nixlore.dev>
In-Reply-To: <909@nixpkgs.nixlore.dev>
References: <909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/909#issuecomment-24107268
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building stuff on stdenv-updates with reverted binutils bump. I got amule to build, but qt48 failed (with link error, previously succeeded on Hydra). This confuses me even more. Does anyone even have a clue where this started? Bisecting stuff that takes hours to build is a bit long, but it could be done.... otherwise adding more features without solving these failings may only cloud the problem.
