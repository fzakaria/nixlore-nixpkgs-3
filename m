From: "meditans" <meditans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us segfaults at startup
Date: Thu, 02 May 2019 18:00:54 +0000
Message-ID: <60784.c488771608@nixpkgs.nixlore.dev>
In-Reply-To: <60784@nixpkgs.nixlore.dev>
References: <60784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60784#issuecomment-488771608
X-GitHub-Login: meditans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer thanks, here's the version of zoom-us:

```
$ nix-store -qd $(command -v zoom-us)
/nix/store/dnjl9vhal6sxi09l3464angvcjhw0a0i-zoom-us-2.8.183302.0415.drv
```

But I wouldn't know what the core file is or how to get it!
