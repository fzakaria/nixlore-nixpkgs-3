From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doom-bcc-git: init at 2018.01.04
Date: Sat, 03 Feb 2018 23:47:58 +0000
Message-ID: <34572.c362866789@nixpkgs.nixlore.dev>
In-Reply-To: <34572@nixpkgs.nixlore.dev>
References: <34572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34572#issuecomment-362866789
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose for `darwin` we need:

```
makeFlags = [ "CC=cc" ];
```
