From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong `self` and `pkgs` names in `all-packages.nix`
Date: Mon, 03 Dec 2018 01:32:01 +0000
Message-ID: <34881.c443563097@nixpkgs.nixlore.dev>
In-Reply-To: <34881@nixpkgs.nixlore.dev>
References: <34881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34881#issuecomment-443563097
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp it might have had something to do with aliases/security updates?

Anyways as I said in https://github.com/NixOS/nixpkgs/pull/51401#issuecomment-443562708 I think we should and ought to be able to do everything but the `pkgs` -> `self` rename at once without issues.
