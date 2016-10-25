From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix shell fails on borgbackup checkout - impure compile target?
Date: Tue, 25 Oct 2016 14:45:25 +0000
Message-ID: <18970.c256055909@nixpkgs.nixlore.dev>
In-Reply-To: <18970@nixpkgs.nixlore.dev>
References: <18970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18970#issuecomment-256055909
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar @FRidh 

https://github.com/RonnyPfannschmidt/borg/tree/nix contains a tree that failed to build last i checked

@Mic92 any idea how to figure what change enables it to work again, note that nix-build works, nix-shell doesnt?
