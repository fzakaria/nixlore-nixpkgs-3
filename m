From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tor browser update fails
Date: Sat, 04 Nov 2017 11:39:24 +0000
Message-ID: <31190.c341890268@nixpkgs.nixlore.dev>
In-Reply-To: <31190@nixpkgs.nixlore.dev>
References: <31190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31190#issuecomment-341890268
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Unfortunately, the primary github mirror is slow to update. I had hoped it would stay current, as I think the cost of blocking github is somewhat higher than blocking the other public mirrors.

In the interim you can do e.g.,

```sh
nix-prefetch-url https://tor.ybti.net/dist/torbrowser/7.0.9/tor-browser-linux64-7.0.9_en-US.tar.xz
```

You can send a blank email to gettor@torproject.org to get alternative download urls, which you can then substitute into the command above.
