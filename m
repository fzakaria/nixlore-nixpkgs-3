From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox fails to build on latest master if compiled with a AMD EPYC 7401P CPU
Date: Tue, 07 Apr 2020 10:27:54 +0000
Message-ID: <84283.c610307708@nixpkgs.nixlore.dev>
In-Reply-To: <84283@nixpkgs.nixlore.dev>
References: <84283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84283#issuecomment-610307708
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@puckipedia 
Ryzen 2700X (zen+): can't reproduce.
GCC output: https://0x0.st/iuhH.txt
`uname -a`: https://0x0.st/iuh8.txt
`/proc/cpuinfo`: https://0x0.st/iuhK.txt
ran it with `watch -n1 ./test.sh` for a good 5 minutes to no results.
