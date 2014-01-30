From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncurses: add --enable-symlinks in configure flag
Date: Thu, 30 Jan 2014 08:12:56 +0000
Message-ID: <1633.c33667537@nixpkgs.nixlore.dev>
In-Reply-To: <1633@nixpkgs.nixlore.dev>
References: <1633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1633#issuecomment-33667537
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat @peti  : Thanks for your messages. I understand maintenance difficulties which involves this massive number of commits, so I was wondering if I miss some obvious guideline. If not yet, it is good to make some note visibly on developing stdenv-updates.

As for this hard-link problem, I have encountered the same kind of problem in different packages (e.g. e2fsprogs). In my case, I need to locate whole nix/store on AFS (that's only allowed for my cluster setup), but fixing all cross-device hard-links may incur too invasive changes to usual users. If we have some way to make an option for it in the long run, that will be great
