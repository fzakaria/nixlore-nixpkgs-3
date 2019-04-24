From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Low priority][Info] Output of ps inside init scripts of zsh- zshrc
Date: Wed, 24 Apr 2019 10:13:56 +0000
Message-ID: <60153.c486162276@nixpkgs.nixlore.dev>
In-Reply-To: <60153@nixpkgs.nixlore.dev>
References: <60153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60153#issuecomment-486162276
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created this issue because some people (I did and saw some similar issues elsewhere on github) probably depend on the output of ps -o cmd,pid to get the current running shell and they may get wrong results..
