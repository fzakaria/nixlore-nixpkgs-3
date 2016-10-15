From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 53 -> 54
Date: Sat, 15 Oct 2016 11:44:14 +0000
Message-ID: <19565.c253979391@nixpkgs.nixlore.dev>
In-Reply-To: <19565@nixpkgs.nixlore.dev>
References: <19565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19565#issuecomment-253979391
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hrmmm not so simple this time :(

```
patching file chrome/common/chrome_paths.cc
Hunk #1 succeeded at 69 (offset 1 line).
Hunk #2 succeeded at 266 (offset 1 line).
Hunk #3 succeeded at 274 (offset 1 line).
Hunk #4 succeeded at 317 (offset 1 line).
Hunk #5 succeeded at 352 (offset 1 line).
sed: can't read chrome/chrome_tests.gypi: No such file or directory
builder for ‘/nix/store/ky882cjxnrnvdqggfs2c2px0342ansb1-chromium-55.0.2883.11.drv’ failed with exit code 2

```
