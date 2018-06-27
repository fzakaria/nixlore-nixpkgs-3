From: "stevenzeck" <stevenzeck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: atom-beta: broken build of 1.29.0-beta
Date: Wed, 27 Jun 2018 23:11:19 +0000
Message-ID: <42618.c400858325@nixpkgs.nixlore.dev>
In-Reply-To: <42618@nixpkgs.nixlore.dev>
References: <42618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42618#issuecomment-400858325
X-GitHub-Login: stevenzeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had issues since https://github.com/NixOS/nixpkgs/commit/2ad8e9a9782f8b208b4dc666b7e773e951f8d5e7

`/nix/store/sl9zydhs79kaf5vs2fas4ig571shcrx5-atom-beta-1.29.0-beta0/bin/.atom-beta-wrapped: line 130: /tmp/atom-build/Atom/atom: No such file or directory`

`/nix/store/y2pi0nfg6rdda9w92pnh1c8nc1jf9vik-atom-1.28.0/share/atom/atom: error while loading shared libraries: libgtk-3.so.0: cannot open shared object file: No such file or directory`
