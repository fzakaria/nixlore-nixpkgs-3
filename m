From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dobi: init at 0.8
Date: Thu, 03 Nov 2016 17:11:45 +0000
Message-ID: <20124.c258209248@nixpkgs.nixlore.dev>
In-Reply-To: <20124@nixpkgs.nixlore.dev>
References: <20124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20124#issuecomment-258209248
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could try to pass `-ldflags` to [`buildFlags`](https://github.com/NixOS/nixpkgs/blob/98a9d815e05dd56aba0f9040d96092335cd90444/pkgs/applications/networking/syncthing012/default.nix#L8)
