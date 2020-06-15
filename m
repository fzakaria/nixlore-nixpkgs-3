From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] [WIP] plasma5: 5.17.5 -> 5.18.5
Date: Mon, 15 Jun 2020 11:09:30 +0000
Message-ID: <84542.c644063374@nixpkgs.nixlore.dev>
In-Reply-To: <84542@nixpkgs.nixlore.dev>
References: <84542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84542#issuecomment-644063374
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have marked kdecoration-viewer as broken for now, as it does not seem like an essential application and there is no fix available. (CC @gnidorah )

If someone needs it, it can be obtained from the release branch like this:

```
nix build -f https://github.com/nixos/nixpkgs/archive/nixos-20.03.tar.gz kdecoration-viewer
./result/bin/kdecoration-viewer
```
