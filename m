From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam doesn't run ("libGL error: failed to load driver: swrast")
Date: Tue, 23 May 2017 07:56:39 +0000
Message-ID: <25957.c303319335@nixpkgs.nixlore.dev>
In-Reply-To: <25957@nixpkgs.nixlore.dev>
References: <25957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25957#issuecomment-303319335
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks pretty wrong to me, could you check the permissions on .local/share/Steam?

```
cp: cannot create regular file '/home/chris/.local/share/Steam/bootstrap.tar.xz': Permission denied```

I also don't think it should be using the swrast driver at all... But no idea if the two issues are related.
