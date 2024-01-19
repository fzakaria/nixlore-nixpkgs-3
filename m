From: "Cloudef" <Cloudef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Fri, 19 Jan 2024 06:31:38 +0000
Message-ID: <9415.c1899842262@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-1899842262
X-GitHub-Login: Cloudef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did this interesting zig program that runs compiled mach-engine binary 
https://gist.github.com/Cloudef/b8c056ee6aff55aac5b5266e88876e76

If distros provided this kind of mapping 
https://gist.github.com/Cloudef/b8c056ee6aff55aac5b5266e88876e76#file-runtime-zig-L113 
either as a binary that can be called or file somewhere (real or virtual), it could be quite distro agnostic.
