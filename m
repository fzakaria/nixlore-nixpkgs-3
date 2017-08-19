From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: 4.0.1 -> 5.0.0rc2
Date: Sat, 19 Aug 2017 19:22:04 +0000
Message-ID: <28410.c323542735@nixpkgs.nixlore.dev>
In-Reply-To: <28410@nixpkgs.nixlore.dev>
References: <28410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28410#issuecomment-323542735
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, llvm tests now try stuff with suid/sgid permission bits and thus fail when sandboxed :-/
