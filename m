From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XDG_RUNTIME_DIR is not set
Date: Wed, 19 Sep 2018 16:32:17 +0000
Message-ID: <46826.c422870261@nixpkgs.nixlore.dev>
In-Reply-To: <46826@nixpkgs.nixlore.dev>
References: <46826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46826#issuecomment-422870261
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just upgraded my system to 218ce4de508 (including a reboot)  and cannot reproduce this.

```
$ echo $XDG_RUNTIME_DIR
/run/user/1000
```
