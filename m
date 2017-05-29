From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql service: change default data directory for 17.09
Date: Mon, 29 May 2017 20:46:29 +0000
Message-ID: <25931.c304728327@nixpkgs.nixlore.dev>
In-Reply-To: <25931@nixpkgs.nixlore.dev>
References: <25931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25931#issuecomment-304728327
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We always have. 

Yes, and that state was clearly marked as undesirable in the module. So, now we have a breaking change that doesn't fix this issue but rather solidifies it even further.

> The [new] one is in the standard upstream location and the standard location for state.

So what? `/lib64/ld-linux-x86-64.so.2` is the standard location for the Linux linker on 64 bit systems. Wanna submit a PR?
