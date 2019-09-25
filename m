From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.xml2rfc: 2.18.0 -> 2.27.1 (and dependency updates)
Date: Wed, 25 Sep 2019 13:38:26 +0000
Message-ID: <68802.c535027153@nixpkgs.nixlore.dev>
In-Reply-To: <68802@nixpkgs.nixlore.dev>
References: <68802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68802#issuecomment-535027153
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you building this derivation?

```
> nix-instantiate -A python3Packages.weasyprint
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/d06ki3nzbmmwlbrzdk6hpsdvvv6h91zk-python3.7-weasyprint-50.drv
```
