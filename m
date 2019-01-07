From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin: stdenv-bootstrap-tools and cc-wrapper test failures
Date: Mon, 07 Jan 2019 17:15:03 +0000
Message-ID: <53496.c452009351@nixpkgs.nixlore.dev>
In-Reply-To: <53496@nixpkgs.nixlore.dev>
References: <53496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53496#issuecomment-452009351
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bootstrap-tools has a [basic test build](https://hydra.nixos.org/job/nixpkgs/trunk/stdenvBootstrapTools.x86_64-darwin.test) but you can also add the tarball to your store and update the stdenv to use it if you want to test it end to end.
