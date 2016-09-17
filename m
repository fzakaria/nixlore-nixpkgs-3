From: "mjhoy" <mjhoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs no longer works on Mac OS <=10.9
Date: Sat, 17 Sep 2016 16:04:45 +0000
Message-ID: <18472.c247784839@nixpkgs.nixlore.dev>
In-Reply-To: <18472@nixpkgs.nixlore.dev>
References: <18472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18472#issuecomment-247784839
X-GitHub-Login: mjhoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just leaving a note for any other 10.9 users. `LnL` on irc pointed me to a [tag](https://github.com/LnL7/nixpkgs/tree/darwin-10.9) for the last commit that supported 10.9, and you can do this:

```
NIX_PATH=nixpkgs=https://github.com/LnL7/nixpkgs/archive/darwin-10.9.tar.gz
```
