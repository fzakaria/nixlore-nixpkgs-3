From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: 0.13.1 -> 0.13.2
Date: Tue, 24 Mar 2020 17:59:54 +0000
Message-ID: <83247.r380565535@nixpkgs.nixlore.dev>
In-Reply-To: <83247@nixpkgs.nixlore.dev>
References: <83247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83247#pullrequestreview-380565535
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

several regressions

```
[5 built (2 failed), 43 copied (2027.9 MiB), 1152.9 MiB DL]
error: build of '/nix/store/8p4299inv57nma311vyw4b9jf8jy8pxa-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/83247
5 package failed to build:
adoptopenjdk-icedtea-web firefox-esr-68-unwrapped xulrunner mozplugger slimerjs

2 package built:
rust-cbindgen thunderbird
```
