From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pitivi outdated
Date: Thu, 17 Sep 2015 09:13:48 +0000
Message-ID: <9894.c141019081@nixpkgs.nixlore.dev>
In-Reply-To: <9894@nixpkgs.nixlore.dev>
References: <9894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9894#issuecomment-141019081
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. I knew about the "Pre-built, distro-agnostic bundle", but I didn't know how strongly they recommended it:

```
[...] when reporting bugs, you should test against those [pre-built], rather than distribution packages.
```

+1 for packaging that. I guess all it needs is `patchelf --set-interpreter ${glibc}...` to work.
