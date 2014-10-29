From: "abiggerhammer" <abiggerhammer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] A language security tool called Hammer is added
Date: Wed, 29 Oct 2014 05:36:17 +0000
Message-ID: <4714.c60876581@nixpkgs.nixlore.dev>
In-Reply-To: <4714@nixpkgs.nixlore.dev>
References: <4714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4714#issuecomment-60876581
X-GitHub-Login: abiggerhammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`-git-export' should have r:sha256 hash `1ay790qi127crxncgsdi4qvai1s0ckq0yzzk19b1zvdlws4rvw93', instead has `1v8f2a6bgjgdkhbqz751bqjlwb9lmqn5x63xcskwcl2b9n36vqi9'
cannot build derivation `/nix/store/rgwxhv5p7x0zs5yjy8c364fpfj0i1ybc-hammer-1.0.0-rc3.drv': 1 dependencies couldn't be built`

The PR would change the hash, wouldn't it. _facepalm_
