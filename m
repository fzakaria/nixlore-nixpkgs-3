From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] invoice2data: init at 0.2.93
Date: Fri, 25 May 2018 12:43:36 +0000
Message-ID: <40925.c392046450@nixpkgs.nixlore.dev>
In-Reply-To: <40925@nixpkgs.nixlore.dev>
References: <40925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40925#issuecomment-392046450
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40925&attempt_id=4b260ca7-90f8-48d6-b797-270aced5ccb0)

Attempted: pythonPackages.invoice2data

Partial log (click to expand)
```
Requirement already satisfied: tzlocal in /nix/store/b8wrn5k66vp4ha3j064zr8dmpy4yrlk7-python2.7-tzlocal-1.5.1/lib/python2.7/site-packages (from dateparser->invoice2data==0.2.93)
Requirement already satisfied: six>=1.5 in /nix/store/vdf3cj4k3v84h8m1h4r6lxminl1h4icz-python2.7-six-1.11.0/lib/python2.7/site-packages (from python-dateutil->dateparser->invoice2data==0.2.93)
Installing collected packages: invoice2data
Successfully installed invoice2data-0.2.93
/private/tmp/nix-build-python2.7-invoice2data-0.2.93.drv-0/invoice2data-0.2.93
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/dgz9rlz2ahnapjdf06fdhvk2lqk9cas8-python2.7-invoice2data-0.2.93/lib  /nix/store/dgz9rlz2ahnapjdf06fdhvk2lqk9cas8-python2.7-invoice2data-0.2.93/bin
patching script interpreter paths in /nix/store/dgz9rlz2ahnapjdf06fdhvk2lqk9cas8-python2.7-invoice2data-0.2.93
wrapping `/nix/store/dgz9rlz2ahnapjdf06fdhvk2lqk9cas8-python2.7-invoice2data-0.2.93/bin/invoice2data'...
```
