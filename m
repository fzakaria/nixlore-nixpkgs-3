From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libsigsegv-2.11 tests fail / cannot compile nix default environment
Date: Wed, 23 Aug 2017 08:14:08 +0000
Message-ID: <28464.c324255704@nixpkgs.nixlore.dev>
In-Reply-To: <28464@nixpkgs.nixlore.dev>
References: <28464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28464#issuecomment-324255704
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, "*exit status: 135*" seemed likely a SIGBUS.
