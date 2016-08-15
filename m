From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redshift: Fix default value of $DISPLAY
Date: Mon, 15 Aug 2016 03:53:57 +0000
Message-ID: <17746.c239724637@nixpkgs.nixlore.dev>
In-Reply-To: <17746@nixpkgs.nixlore.dev>
References: <17746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17746#issuecomment-239724637
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anderspapitto I don't know, alas. `DISPLAY` itself seems fine though\* —

```
$ echo $DISPLAY
:0
```

— it's only NixOS's configuration option `services.xserver.display` that's set to null.

(\* Edit: In normal user environments, not in the environment of the Redshift service, that is.)
