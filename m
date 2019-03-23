From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maintainers for jsonrpclib-helix
Date: Sat, 23 Mar 2019 12:15:43 +0000
Message-ID: <54249.c475864986@nixpkgs.nixlore.dev>
In-Reply-To: <54249@nixpkgs.nixlore.dev>
References: <54249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54249#issuecomment-475864986
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a fair point. I guess my main concern are the derivatives, e.g. [electrum-dash](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/electrum/dash.nix), which is unmaintained and likely using an insecure upstream version.

Also I'm not using (nor going to use) electrum-ltc anymore, so ideally I'd like to remove myself from the maintainers, leaving the package unmaintained.
