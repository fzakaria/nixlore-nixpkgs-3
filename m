From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [llvm] Desktop icons oversaturated with red after December 11 2016 update
Date: Wed, 08 Feb 2017 21:11:29 +0000
Message-ID: <22567.c278462866@nixpkgs.nixlore.dev>
In-Reply-To: <22567@nixpkgs.nixlore.dev>
References: <22567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22567#issuecomment-278462866
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose reverting https://github.com/llvm-mirror/llvm/commit/c280d74837d8 is the easiest course of action now.  I see we've left 16.09 branch on llvm-3.9.0, so it shouldn't be affected by this.
