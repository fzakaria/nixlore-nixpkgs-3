From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Rework goPackages
Date: Wed, 29 Jun 2016 20:10:10 +0000
Message-ID: <16017.c229473327@nixpkgs.nixlore.dev>
In-Reply-To: <16017@nixpkgs.nixlore.dev>
References: <16017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16017#issuecomment-229473327
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be as easy as using `go get github.com/ncw/rclone` as stated in http://rclone.org/install/, then go to `$GOPATH/src/github.com/ncw/rclone`, execute `go2nix save` and you should see 2 files there `default.nix` and `deps.json`. If something goes wrong it'll be `go2nix` bug that you can report there.
