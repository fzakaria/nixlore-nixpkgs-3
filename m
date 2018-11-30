From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong `self` and `pkgs` names in `all-packages.nix`
Date: Fri, 30 Nov 2018 13:41:10 +0000
Message-ID: <34881.c443206563@nixpkgs.nixlore.dev>
In-Reply-To: <34881@nixpkgs.nixlore.dev>
References: <34881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34881#issuecomment-443206563
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, the first parameter is neither *self* nor *super* but the *super* of the subsequent stage...
