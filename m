From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QT version mismatch error
Date: Tue, 03 Apr 2018 19:46:22 +0000
Message-ID: <37864.c378373007@nixpkgs.nixlore.dev>
In-Reply-To: <37864@nixpkgs.nixlore.dev>
References: <37864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37864#issuecomment-378373007
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel I am not sure if this works as a test case, but when I switched from 17.09 to 18.03, kdenlive segfaulted with `Cannot mix incompatible QT library` message, and `nix-collect-garbage -d` solved the issue. I am not an expert in Nix, but I though that collecting garbage only deleted the "old" store paths that are not used by current generation. Unfortunately, as I've already collected the garbage, I cannot provide any info about it. If this happens again, I'll definetely send a ping here.
