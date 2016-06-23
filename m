From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iTerm2: 2.1.4 -> 3.0.2 and refactoring
Date: Thu, 23 Jun 2016 15:48:24 +0000
Message-ID: <16459.c228094051@nixpkgs.nixlore.dev>
In-Reply-To: <16459@nixpkgs.nixlore.dev>
References: <16459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16459#issuecomment-228094051
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, how would you now change the nix expression? There is no `xcodebuild` or `xcode` package I guess. Also just found [xcodewrapper](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/mobile/xcodeenv/xcodewrapper.nix#L4). Maybe we can use it to solve the xcode problem for all packages depending on xcode? :)
