From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crystal: 0.23.0 -> 0.23.1
Date: Tue, 03 Oct 2017 18:31:40 +0000
Message-ID: <29966.c333936765@nixpkgs.nixlore.dev>
In-Reply-To: <29966@nixpkgs.nixlore.dev>
References: <29966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29966#issuecomment-333936765
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, so I misunderstood the problem, what make archlinux successfully build 0.23.1 is `make --no-debug`, not `llvm_5`. (By the way, they use `--no-debug` for the reason other then this issue)

I did a quick testing to build crystal using old version of crystal ( https://gist.github.com/sifmelcara/c5d5b0670bf82693a5bdc9468bb16fb9 )
It builds, but the compiled binary seems to report wrong version...
