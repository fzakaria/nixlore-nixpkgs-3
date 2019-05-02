From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us segfaults at startup
Date: Thu, 02 May 2019 17:56:59 +0000
Message-ID: <60784.c488770237@nixpkgs.nixlore.dev>
In-Reply-To: <60784@nixpkgs.nixlore.dev>
References: <60784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60784#issuecomment-488770237
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's useful to get the version of zoom-us you are using. You can get the drv like this:

```
$ nix-store -qd $(command -v zoom-us)
/nix/store/f4fixp5ylql7fff0w7nyyr2wnqdl75rf-zoom-us-2.7.162522.0121.drv
```

Also uploading the core file is always helpful (```core.*```).
