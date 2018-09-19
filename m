From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.go-x11-client: init at 0.0.4.1
Date: Wed, 19 Sep 2018 14:46:23 +0000
Message-ID: <46885.c422832087@nixpkgs.nixlore.dev>
In-Reply-To: <46885@nixpkgs.nixlore.dev>
References: <46885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46885#issuecomment-422832087
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So basically this is just an additional source for some packages. You could put that into a let-expression in `deepin/default.nix` and inherit it to any packages that need it. This achieves the same result but without exposing `deepin.go-x11-client` as a separate package in nixpkgs (which I would prefer to avoid).
