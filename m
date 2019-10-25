From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerline-rs: 0.1.9 -> 0.2.0
Date: Fri, 25 Oct 2019 12:11:07 +0000
Message-ID: <71976.c546328730@nixpkgs.nixlore.dev>
In-Reply-To: <71976@nixpkgs.nixlore.dev>
References: <71976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71976#issuecomment-546328730
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the failure with `nix-review`. Try running the following command in the root of nixpkgs:
```sh
nix-env -f . -qaP --xml --out-path --show-trace --meta
```
