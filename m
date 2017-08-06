From: "tad-lispy" <tad-lispy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running LXD > 2.3 on NixOS
Date: Sun, 06 Aug 2017 07:47:11 +0000
Message-ID: <27967.c320491581@nixpkgs.nixlore.dev>
In-Reply-To: <27967@nixpkgs.nixlore.dev>
References: <27967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27967#issuecomment-320491581
X-GitHub-Login: tad-lispy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your attention here @stgraber. Unfortunately I've tried both without success.

```
# lxd init
error: The server is missing the required "storage" API extension

# lxc network create lxdbr0 type=bridge
error: not implemented
```
