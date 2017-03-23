From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xserver: check that selected layout exists
Date: Thu, 23 Mar 2017 15:18:29 +0000
Message-ID: <23709.c288752995@nixpkgs.nixlore.dev>
In-Reply-To: <23709@nixpkgs.nixlore.dev>
References: <23709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23709#issuecomment-288752995
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails on multi-layout setups:

```
Selected X11 keyboard layout (us,ru) does not exist.
```

EDIT: while you are fixing that a little nitpick: we usually name derivations (opposed to variables and functions) `lisp-style`, not `camelStyle`.
