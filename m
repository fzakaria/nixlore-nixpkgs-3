From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] vscode-extensions.ms-python.python: 2019.6.24221 -> 2019.8.29288
Date: Thu, 15 Aug 2019 15:32:13 +0000
Message-ID: <66501.c521684832@nixpkgs.nixlore.dev>
In-Reply-To: <66501@nixpkgs.nixlore.dev>
References: <66501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66501#issuecomment-521684832
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eadwu yeah, I can nix-prefetch this file from AWS us-east-1, but can't nix-prefetch it from my machine in Kyiv. OTOH, the regular download works fine (firefox). I can't say what is this issue about... I've seen a thread about Nix Fastly binary cache behaving same for some users.

I found this in their `.nuspec` file:
```
<projectUrl>https://github.com/Microsoft/python-language-server</projectUrl>
```
Bunch of DLLs is probably .NET core disttrib
