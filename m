From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-browsed: build with Avahi
Date: Thu, 12 Mar 2015 10:05:40 +0000
Message-ID: <6770.c78452508@nixpkgs.nixlore.dev>
In-Reply-To: <6770@nixpkgs.nixlore.dev>
References: <6770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6770#issuecomment-78452508
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avahi is enabled by default, of course.

```
AC_ARG_ENABLE([avahi],
    [AS_HELP_STRING([--disable-avahi], [Disable DNS Service Discovery support using Avahi.])],
    [enable_avahi="$enableval"],
    [enable_avahi=yes]
)
```

(and there is no `--enable-avahi` key, there is `--disable-avahi`).
