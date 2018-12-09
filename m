From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: noOverflow: An effort to fight integer overflow for security and correctness
Date: Sun, 09 Dec 2018 13:27:24 +0000
Message-ID: <51649.c445538317@nixpkgs.nixlore.dev>
In-Reply-To: <51649@nixpkgs.nixlore.dev>
References: <51649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51649#issuecomment-445538317
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't expect this will be easy.  In C code I suspect it's very often not expressed whether an overflow (or lossy narrowing) is intentional or not.  You might consider focusing on a smaller package set and wider set of problems than just integer overflow.
