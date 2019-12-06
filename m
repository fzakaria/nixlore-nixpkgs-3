From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant: add zha
Date: Fri, 06 Dec 2019 20:49:10 +0000
Message-ID: <75111.c562732088@nixpkgs.nixlore.dev>
In-Reply-To: <75111@nixpkgs.nixlore.dev>
References: <75111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75111#issuecomment-562732088
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please fix eval errors:
```
zigpy-deconz/default.nix:1:1 called without required argument 'pyserial-asyncio'
```
