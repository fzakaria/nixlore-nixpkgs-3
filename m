From: "sobi3ch" <sobi3ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slack crashes on upload
Date: Thu, 02 Sep 2021 06:52:25 +0000
Message-ID: <58273.c911277792@nixpkgs.nixlore.dev>
In-Reply-To: <58273@nixpkgs.nixlore.dev>
References: <58273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58273#issuecomment-911277792
X-GitHub-Login: sobi3ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem here
```
Snap 4.19.2 64-bit
Ubuntu 20.04.3 LTS
```
..and same solution works like a charm
> _I stopped slack, removed the cache directory: `~/snap/slack/common/.cache`, and launched slack again. Everything is back to normal._

Thanks @ahmad-elkomey
