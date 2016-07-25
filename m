From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust{Beta,Unstable} is outdated
Date: Mon, 25 Jul 2016 14:03:38 +0000
Message-ID: <17097.c234962127@nixpkgs.nixlore.dev>
In-Reply-To: <17097@nixpkgs.nixlore.dev>
References: <17097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17097#issuecomment-234962127
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`head.nix` doesn't work as there is reference to a `use-rustc-1.9.0.patch` in the `patches` folder which isn't there.
