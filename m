From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pympress: init at 1.2.0
Date: Tue, 24 Sep 2019 11:33:39 +0000
Message-ID: <62137.c534517090@nixpkgs.nixlore.dev>
In-Reply-To: <62137@nixpkgs.nixlore.dev>
References: <62137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62137#issuecomment-534517090
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar, nope, dropping LD_LIBRARY_PATH does not change anything.

I just noticed on Ubuntu that video works when I'm in bash but not in zsh, haven't verified on NixOS yet.

edit: any tips on using `strace -f`? I see a crazy deluge of information
