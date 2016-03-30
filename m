From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Glamor doesn't work
Date: Wed, 30 Mar 2016 00:39:23 +0000
Message-ID: <14286.c203170299@nixpkgs.nixlore.dev>
In-Reply-To: <14286@nixpkgs.nixlore.dev>
References: <14286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14286#issuecomment-203170299
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW. I've set:

```
services.xserver.deviceSection = ''
  Option "DRI" "3"
'';
```

and finally got tearing-free experience everywhere without an OpenGL compositor on Intel! I.e. no more tears when fast-scrolling in Firefox on XFCE. It would be nice when it finally is enabled by default (I suppose it isn't now due to potential stability issues).
