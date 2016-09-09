From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libEGL.so.1: undefined reference to `wl_proxy_*`
Date: Fri, 09 Sep 2016 06:32:35 +0000
Message-ID: <16779.c245831201@nixpkgs.nixlore.dev>
In-Reply-To: <16779@nixpkgs.nixlore.dev>
References: <16779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16779#issuecomment-245831201
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encounter this problem with firefox on NixOS unstable 16.09pre90254.6b20d5b (Flounder).

```
Sep 09 08:22:19 rz xsession[1009]: XPCOMGlueLoad error for file /nix/store/0zd2d6kb0mdyc5kkwar1dlafjr2hbyv1-firefox-unwrapped-46.0.1/lib/firefox-46.0.1/libxul.so:
Sep 09 08:22:19 rz xsession[1009]: /run/opengl-driver/lib/libEGL.so.1: undefined symbol: wl_proxy_marshal_constructor_versioned
Sep 09 08:22:19 rz xsession[1009]: Couldn't load XPCOM.
```
