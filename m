From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: nodejs-5_x : no-xcode.patch fails
Date: Fri, 15 Jan 2016 08:29:07 +0000
Message-ID: <12305.c171900452@nixpkgs.nixlore.dev>
In-Reply-To: <12305@nixpkgs.nixlore.dev>
References: <12305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12305#issuecomment-171900452
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building master still is failing with:

```
applying patch /nix/store/arr44nw7q2pcy1xj6dv4l3v1m4wmfn4v-no-xcode.patch
patching file tools/gyp/pylib/gyp/xcode_emulation.py
Hunk #4 FAILED at 1040.
1 out of 4 hunks FAILED -- saving rejects to file tools/gyp/pylib/gyp/xcode_emulation.py.rej
builder for ‘/nix/store/gyan8xs55dmf5pjgmyhbqnlzmgyqr4m3-nodejs-5.1.1.drv’ failed with exit code 1
```
