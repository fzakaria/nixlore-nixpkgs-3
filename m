From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy3: remove runtime-wrapper
Date: Sat, 22 Dec 2018 08:35:01 +0000
Message-ID: <52635.c449555256@nixpkgs.nixlore.dev>
In-Reply-To: <52635@nixpkgs.nixlore.dev>
References: <52635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52635#issuecomment-449555256
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After removing LD_LIBRARY_PATH it was set to `/build/...` also I and nix have not spotted the string reference in the binary. The build artifacts are now in a different directory which makes their packaging tool picking them up, but not the tests appearently. I spent the whole day re-compiling pypy. If you want to find a workaround, go for it.
