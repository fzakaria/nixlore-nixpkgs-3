From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddgr: init at 1.1
Date: Fri, 01 Dec 2017 21:18:37 +0000
Message-ID: <32222.c348616839@nixpkgs.nixlore.dev>
In-Reply-To: <32222@nixpkgs.nixlore.dev>
References: <32222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32222#issuecomment-348616839
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess there is a small typo:

```diff
- '(-t --time'{-t,--time}'[limit search duration]:d/w/m'
+ '(-t --time)'{-t,--time}'[limit search duration]:d/w/m'
```
this could be also fixed upstream.
