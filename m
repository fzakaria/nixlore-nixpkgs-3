From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] palemoon: 28.6.0.1 -> 28.7.0, drop hardeningDisable
Date: Fri, 23 Aug 2019 09:12:51 +0000
Message-ID: <66669.c524239281@nixpkgs.nixlore.dev>
In-Reply-To: <66669@nixpkgs.nixlore.dev>
References: <66669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66669#issuecomment-524239281
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the following build error.

```
builder for '/nix/store/zwbi8p1ixd8xw653m8dr6zq2zmyw8wi0-palemoon-28.6.1.drv' failed with exit code 2; last 10 log lines:
   7:42.97              ^
   7:47.44 libgfx_layers.a.desc
   7:53.01 make[4]: *** [/build/source/config/recurse.mk:71: layout/base/target] Error 2
   7:59.98 make[4]: *** [/build/source/config/recurse.mk:71: dom/bindings/target] Error 2
   7:59.99 make[3]: *** [/build/source/config/recurse.mk:33: compile] Error 2
   8:00.01 make[2]: *** [/build/source/config/rules.mk:494: default] Error 2
   8:00.01 make[1]: *** [/build/source/client.mk:414: realbuild] Error 2
   8:00.01 make: *** [client.mk:170: build] Error 2
   8:00.08 63 compiler warnings present.
   8:00.22 Notification center failed: Install the python dbus module to get a notification when the build finishes.
cannot build derivation '/nix/store/m4klrfw44kblz9ikjcjfm16v4y0ci6zy-env.drv': 1 dependencies couldn't be built
```
