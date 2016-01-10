From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin: nodejs-5_x : no-xcode.patch fails
Date: Sun, 10 Jan 2016 18:21:08 +0000
Message-ID: <12305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12305
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails because the no-xcode patch against `tools/gyp/pylib/gyp/xcode_emulation.py` cannot be applied. 

I had a short look if it was something easy and straight forward to fix but the function `_AppendPlatformVersionMinFlags` did apparently change quite a bit and I have no idea what is going on in there.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12305
