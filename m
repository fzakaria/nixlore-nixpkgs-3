From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libeatmydata binary does not work
Date: Mon, 06 Jul 2015 15:42:04 +0000
Message-ID: <8665.c118900980@nixpkgs.nixlore.dev>
In-Reply-To: <8665@nixpkgs.nixlore.dev>
References: <8665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8665#issuecomment-118900980
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this:

```
❯ PATH=/nix/store/x26ch4jk4zwwxnl7hrb13fxsrf7mw222-libeatmydata-82/bin:$PATH eatmydata uname
Linux
```

works correctly.
