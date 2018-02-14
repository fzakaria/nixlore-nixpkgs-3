From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx service: Make http2 an option.
Date: Wed, 14 Feb 2018 17:26:45 +0000
Message-ID: <32858.c365682192@nixpkgs.nixlore.dev>
In-Reply-To: <32858@nixpkgs.nixlore.dev>
References: <32858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32858#issuecomment-365682192
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> HTTP 2 can break some things, for example due to this Chrome bug:
>
> https://bugs.chromium.org/p/chromium/issues/detail?id=796199

It turned out not to be a bug in Chrome, but in nginx. The bug now contains updated information.

I'll open an issue to discuss whether we should change an nginx setting that works around this, as it is affecting all browsers and HTTP/2 is on by default on NixOS.
