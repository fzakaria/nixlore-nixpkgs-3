From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] [darwin] Security fixes
Date: Thu, 12 Apr 2018 20:02:19 +0000
Message-ID: <38865.c380927361@nixpkgs.nixlore.dev>
In-Reply-To: <38865@nixpkgs.nixlore.dev>
References: <38865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38865#issuecomment-380927361
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this might have broken pinentry.

```
Touch ./pinentry-mac-dhxutgwbgiovlqgwbodflwnujcsw/Build/Products/Release/pinentry-mac.app
    cd /private/tmp/nix-build-pinentry-mac-0.9.4.drv-0/source
    /usr/bin/touch -c ./pinentry-mac-dhxutgwbgiovlqgwbodflwnujcsw/Build/Products/Release/pinentry-mac.app

** BUILD SUCCEEDED **
installing
mv: cannot stat 'Products/Release/pinentry-mac.app': No such file or directory
builder for '/nix/store/r32yi5r0q50aznbig5yj10z7rhp1irgz-pinentry-mac-0.9.4.drv' failed with exit code 1
```
