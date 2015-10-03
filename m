From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Git tags for NixOS releases
Date: Sat, 03 Oct 2015 09:40:47 +0000
Message-ID: <9009.c145230988@nixpkgs.nixlore.dev>
In-Reply-To: <9009@nixpkgs.nixlore.dev>
References: <9009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9009#issuecomment-145230988
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar: Since you are the release manager, would you mind creating the "15.09-beta" tag?

I believe this is the commit to tag:

```
$ git merge-base origin/release-15.09 origin/master
977731f6c2227bc48ff2f9f628a30e3e38e09b4b
```

Update: that way we get useful "git describe" on master too.
