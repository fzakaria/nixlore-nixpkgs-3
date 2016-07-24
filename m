From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pitivi: 0.95 -> 0.96 (fixes startup error)
Date: Sun, 24 Jul 2016 11:07:53 +0000
Message-ID: <17228.c234771281@nixpkgs.nixlore.dev>
In-Reply-To: <17228@nixpkgs.nixlore.dev>
References: <17228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17228#issuecomment-234771281
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess that message means that proxy editing will be disabled.

```
        if not self.__encoding_profile:
            self.proxyingUnsupported = True

            self.error("Not supporting any proxy formats!")
            return
```
