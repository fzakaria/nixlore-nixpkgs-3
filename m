From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boost 1.70 cmake config broken
Date: Mon, 24 Jun 2019 23:10:37 +0000
Message-ID: <63104.c505214818@nixpkgs.nixlore.dev>
In-Reply-To: <63104@nixpkgs.nixlore.dev>
References: <63104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63104#issuecomment-505214818
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ktf Great! Do you mind opening a PR?

Regarding `$outputFoo`, I believe it's meant to provide a framework for generic builders. There is documentation in manual https://nixos.org/nixpkgs/manual/#multiple-output-file-type-groups . Most expressions in nixpkgs use `$out`, `$dev` and such, your use case is currently not supported.
