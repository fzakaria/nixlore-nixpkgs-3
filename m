From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prusa-slicer: 2.1.1 -> 2.2.0
Date: Mon, 23 Mar 2020 13:39:16 +0000
Message-ID: <82551.c602594467@nixpkgs.nixlore.dev>
In-Reply-To: <82551@nixpkgs.nixlore.dev>
References: <82551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82551#issuecomment-602594467
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building looks good, when starting I immediately get

```
[2020-03-23 14:36:05.454724] [0x00007f88637fe700] [error]   Unable to initialize hidapi library: failed to load libudev.so.1 or libudev.so.0
```

Does that affect the USB connection to the printer? I don't know yet.

Everything else looks fine to me.
