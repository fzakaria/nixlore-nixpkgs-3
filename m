From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set CONFIG_SHELL to stdenv.shell in default builder
Date: Fri, 28 Dec 2012 10:14:48 +0000
Message-ID: <233.c11728947@nixpkgs.nixlore.dev>
In-Reply-To: <233@nixpkgs.nixlore.dev>
References: <233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233#issuecomment-11728947
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record: saying that I don't want bootstrap and setting CONFIG_SHELL allowed me to build previously-failing stdenv-bootstrap gcc on Ubuntu on ARM. And the failure was in installation phase.

I also guess this should improve purity in some cases which seems to be a general good...

As for preHook, I am not sure how can I override it without patching nixpkgs.
