From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utillinux: set default wordlist for look
Date: Fri, 02 Feb 2018 20:56:31 +0000
Message-ID: <34486.c362704884@nixpkgs.nixlore.dev>
In-Reply-To: <34486@nixpkgs.nixlore.dev>
References: <34486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34486#issuecomment-362704884
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, GitHub doesn't want to show it immediately, but in 00cafb4c8d48641a7048d9652b70ec12234601a4 I did add an option to install a single worldlist. The build it not optimised much for this case, though (I do skip building spelling dictionaries if they will not be installed).

Edited to add: apparently, the best way to make the cross-reference show up already is to complain about it in a comment…
