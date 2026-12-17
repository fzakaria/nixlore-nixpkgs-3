From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] imagemagick: enable strictDeps, structuredAttrs, improve cross, use ghostscript_headless
Date: Thu, 17 Dec 2026 13:29:40 +0000
Message-ID: <603207.c7807510194@nixpkgs.nixlore.dev>
In-Reply-To: <603207@nixpkgs.nixlore.dev>
References: <603207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603207#issuecomment-7807510194
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 603207 --package imagemagickBig.tests --package imagemagick_light --package imagemagickBig --package imagemagick_light.tests --package paperless-ngx`
Commit: `ff81e3c083c2fe2e3b1adf59726aad37651ab981`

---
### `x86_64-linux`

  ✅ 6 tests built:

- imagemagick_light.tests.pkg-config
- imagemagickBig.tests.pkg-config
- imagemagickBig.tests.nixos-icons
- imagemagickBig.tests.ImageMagick
- imagemagickBig.tests.img2pdf
- imagemagickBig.tests.willow

  ✅ 3 packages built:

- imagemagick_light
- imagemagickBig
- paperless-ngx
