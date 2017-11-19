From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bfd, opcodes: Init separate derivations for binutils libraries
Date: Sun, 19 Nov 2017 03:58:51 +0000
Message-ID: <30484.c345490230@nixpkgs.nixlore.dev>
In-Reply-To: <30484@nixpkgs.nixlore.dev>
References: <30484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30484#issuecomment-345490230
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually that patch was merged and reportedly solved the issue. Glibc must have regressed since then. I've commited the following patch to staging: https://github.com/NixOS/nixpkgs/commit/c76890f2fe24ca64bc216515149f7316080912f0 . It is worth fixing the issue upstream (I've confirmed that 2.29.1 is affected too) and my patch is not worth upstreaming as it is, but it is safe and it works.
