From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Update versions
Date: Mon, 01 Jun 2015 23:41:38 +0000
Message-ID: <7402.c107747735@nixpkgs.nixlore.dev>
In-Reply-To: <7402@nixpkgs.nixlore.dev>
References: <7402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7402#issuecomment-107747735
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up @aszlig, apparently, chromium is in the process of transitioning their build from `gyp` to something called `gn`, which generates `ninja` build files. I'm no sure how well current versions are already buildable by `gn` but the current stable sure has a BUILD.gn file. Maybe we should keep fixing the current build until we successfully build it by `gn`

### References

https://code.google.com/p/chromiumembedded/issues/detail?id=1403 as well as 1404
https://chromium.googlesource.com/chromium/src/+/master/tools/gn/README.md
https://code.google.com/p/chromium/issues/detail?id=321352
