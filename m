From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Preview: deterministic build
Date: Sun, 21 Sep 2014 07:23:33 +0000
Message-ID: <2281.c56291502@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281#issuecomment-56291502
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm curious about the motivation to provide custom `date` command, pass the `__TIME__` macros, etc., when libfaketime should kill all these cases. You also make libfaketime opt-in per-package. Is that all because there's (expected to be) some nontrivial performance penalty when using libfaketime?
