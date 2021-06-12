From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some faust scripts only work in nix-shell
Date: Sat, 12 Jun 2021 14:14:37 +0000
Message-ID: <78610.c860059359@nixpkgs.nixlore.dev>
In-Reply-To: <78610@nixpkgs.nixlore.dev>
References: <78610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78610#issuecomment-860059359
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnetophon I believe this is a fix; are you able to test this?  I successfully compiled your example with `faust2alqt`.

https://github.com/NixOS/nixpkgs/commit/ceed1e28400a73e1bb2e18cc20ff1683056e6ab5

(or my branch here https://github.com/pmahoney/nixpkgs/tree/faust-outside-nix-shell)
