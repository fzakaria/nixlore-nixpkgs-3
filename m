From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ice-bar: disable automatic update checks by default
Date: Sun, 27 Dec 2026 20:12:12 +0000
Message-ID: <608196.c8129432316@nixpkgs.nixlore.dev>
In-Reply-To: <608196@nixpkgs.nixlore.dev>
References: <608196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608196#issuecomment-8129432316
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227201212.gz76kEj-dvIpYKEnbj91olQ0kr7gYz2HjOEwMgCHFQs@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 608196`
Commit: `70c0659e41210778254b7c6467e026bd59a1f5f0`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- ice-bar

---

ice-bar
<pre>Contents/Frameworks/Sparkle.framework/Versions/B/Updater.app
Contents/Frameworks/Sparkle.framework/Versions/B
Contents/Frameworks/Sparkle.framework
entering nested bundle Contents/Frameworks/Sparkle.framework/Versions/B/XPCServices/Downloader.xpc
shallow signing enabled; bundle will be copied instead of signed
leaving nested bundle Contents/Frameworks/Sparkle.framework/Versions/B/XPCServices/Downloader.xpc
entering nested bundle Contents/Frameworks/Sparkle.framework/Versions/B/XPCServices/Installer.xpc
shallow signing enabled; bundle will be copied instead of signed
leaving nested bundle Contents/Frameworks/Sparkle.framework/Versions/B/XPCServices/Installer.xpc
entering nested bundle Contents/Frameworks/Sparkle.framework/Versions/B/Updater.app
shallow signing enabled; bundle will be copied instead of signed
leaving nested bundle Contents/Frameworks/Sparkle.framework/Versions/B/Updater.app
entering nested bundle Contents/Frameworks/Sparkle.framework/Versions/B
shallow signing enabled; bundle will be copied instead of signed
leaving nested bundle Contents/Frameworks/Sparkle.framework/Versions/B
entering nested bundle Contents/Frameworks/Sparkle.framework
shallow signing enabled; bundle will be copied instead of signed
leaving nested bundle Contents/Frameworks/Sparkle.framework
signing bundle at /nix/store/b3pa49c6wa37p7mdgdb4qr3qrh2l7icx-ice-bar-0.11.12/Applications/Ice.app into /nix/store/b3pa49c6wa37p7mdgdb4qr3qrh2l7icx-ice-bar-0.11.12/Applications/Ice.app
signing main executable Contents/MacOS/Ice</pre>
