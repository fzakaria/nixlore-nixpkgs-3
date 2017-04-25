From: "LebedevRI" <LebedevRI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: Removed unneeded dependencies, update Lua to 5.3
Date: Tue, 25 Apr 2017 13:02:15 +0000
Message-ID: <25133.c297022637@nixpkgs.nixlore.dev>
In-Reply-To: <25133@nixpkgs.nixlore.dev>
References: <25133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25133#issuecomment-297022637
X-GitHub-Login: LebedevRI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 
Hi.

As darktable dev, i can say that i'm quite sure that darktable itself does not directly use any of those deps which are being suggested in https://github.com/NixOS/nixpkgs/pull/25133#issuecomment-296440654, namely: pcre, libpthreadstubs, epoxy, udev
I'm not too sure about libpthreadstubs, we do hard-require pthreads...

Is the default.nix supposed to contain only the application's direct dependencies, or all the transitive deps too?
