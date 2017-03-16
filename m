From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk3: segfault on Darwin
Date: Thu, 16 Mar 2017 11:49:06 +0000
Message-ID: <23946.c287034218@nixpkgs.nixlore.dev>
In-Reply-To: <23946@nixpkgs.nixlore.dev>
References: <23946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23946#issuecomment-287034218
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure this case is also fixed by https://github.com/NixOS/nixpkgs/pull/22571, but I run into this now with the example.

```
(example:55230): Gtk-WARNING **: Locale not supported by C library.
        Using the fallback 'C' locale.
2017-03-16 12:46:15.955 example[55230:2689031] *** WARNING: Method userSpaceScaleFactor in class NSView is deprecated on 10.7 and later. It should not be used in new applications. Use convertRectToBacking: instead.
Bus error: 10
```
