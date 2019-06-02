From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnat: init at 9
Date: Sun, 02 Jun 2019 08:47:08 +0000
Message-ID: <62314.c498011853@nixpkgs.nixlore.dev>
In-Reply-To: <62314@nixpkgs.nixlore.dev>
References: <62314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62314#issuecomment-498011853
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not what I meant.  I got
> checking for clearerr_unlocked... configure: error: C++ compiler missing or inoperational

(the previously failing test for ADA working did succeed)  The gnatboot from Gentoo seems not to support C++ (by looking at the files), but recent gcc versions are partially written in C++ and I suspect they can't automatically bootstrap without a C++ compiler.
