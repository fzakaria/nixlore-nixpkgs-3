From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Child Bash shells misbehave
Date: Thu, 06 Jul 2017 00:10:55 +0000
Message-ID: <27126.c313260120@nixpkgs.nixlore.dev>
In-Reply-To: <27126@nixpkgs.nixlore.dev>
References: <27126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27126#issuecomment-313260120
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, yeah, it's hard to say where this issue should be placed.  I'm OK if someone wants to close it.  I filed it here because I think nixpkgs is doing something special to make the top-level shell work nicely, because when I make a derivation in my own naive way with Nix's built-in `derivation` command and `bash` from nixpkgs as the builder, I get the same bad behavior at the top level Bash process (e.g. the up arrow doesn't work).  I'd be interested to know what nixpkgs is doing to make the top-level Bash work properly, because that would help me for my use case and that could help make the child processes work too.
