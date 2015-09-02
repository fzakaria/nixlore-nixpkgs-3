From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postfix upgrade fails on 15.09
Date: Wed, 02 Sep 2015 08:48:06 +0000
Message-ID: <9521.c136980382@nixpkgs.nixlore.dev>
In-Reply-To: <9521@nixpkgs.nixlore.dev>
References: <9521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9521#issuecomment-136980382
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I upgraded from 14.12 to 15.09 some days ago, I did not have that issue. I have the same warnings (which is an issue in itself) but not this part, which seems to be the killer:

```
[...] postfix/master[15187]: fatal: open lock file /var/lib/postfix/master.lock: cannot open file: Permission denied
```

I'd have a look at that file.
