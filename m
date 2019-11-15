From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia: 0.10.0 -> 0.11.0
Date: Fri, 15 Nov 2019 08:21:26 +0000
Message-ID: <73104.c554260792@nixpkgs.nixlore.dev>
In-Reply-To: <73104@nixpkgs.nixlore.dev>
References: <73104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73104#issuecomment-554260792
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW @worldofpeace setting the ulimit fails the build locally for me, with:

```
/nix/store/kirg08m7yzlp226q7ki61q9j5zjf1x9p-stdenv-linux/setup: line 97: ulimit: open files: cannot modify limit: Operation not permitted
```

Pushed a revert.
