From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium vaapi support
Date: Wed, 28 Dec 2016 22:24:27 +0000
Message-ID: <21481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21481
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Ubuntu and Debian, as far as i can tell, have a [hardware video acceleration patch](https://github.com/saiarcot895/chromium-ubuntu-build/blob/master/debian/patches/enable_vaapi_on_linux.diff) to enable chromium hardware acceleration on linux.
It seems that user-side patching for chromium is not very doable for now, maybe that's another thing that could change (but the build takes a long time anyways).

See also: https://aur.archlinux.org/packages/chromium-vaapi/

It might be a good idea to also include this patch (with updated paths).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21481
