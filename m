From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoPackage: include goDeps in nix-shell GOPATH
Date: Fri, 17 Jun 2016 16:53:41 +0000
Message-ID: <16297.c226822435@nixpkgs.nixlore.dev>
In-Reply-To: <16297@nixpkgs.nixlore.dev>
References: <16297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16297#issuecomment-226822435
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested you version and it didn't create any link to dependencies sources when used with current master. This one worked and build proper `GOPATH` with all needed sources for me.
