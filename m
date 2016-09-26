From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix shell fails on borgbackup checkout - impure compile target?
Date: Mon, 26 Sep 2016 09:30:28 +0000
Message-ID: <18970.c249522596@nixpkgs.nixlore.dev>
In-Reply-To: <18970@nixpkgs.nixlore.dev>
References: <18970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18970#issuecomment-249522596
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you need to clean up your repository. Remove 
`/home/ronny/Projects/personal/borg/src/borg/compress.cpython-34m.so` and try again.

When I use editable mode with extension modules I typically have a `make clean` defined that removes all non-git-maintained files.
