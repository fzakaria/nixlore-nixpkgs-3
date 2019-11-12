From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipenv broken on nixos-19.09
Date: Tue, 12 Nov 2019 10:33:17 +0000
Message-ID: <73254.c552834635@nixpkgs.nixlore.dev>
In-Reply-To: <73254@nixpkgs.nixlore.dev>
References: <73254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73254#issuecomment-552834635
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've backported the commits to 19.09 just now.

Fantastic, thanks!

> Typically you should use `nix run` instead of `nix-shell`. No need for unsetting `PYTHONPATH` in that case.

I used `nix-shell --run` as a minimal example to showcase the bug. I am using `nix-shell` with `direnv` to prepare a local Python development environment on my macbook. Should I use `nix run` instead of `nix-shell` for this? What documentation should I read?
