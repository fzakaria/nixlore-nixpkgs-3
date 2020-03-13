From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.iso_minimal.i686-linux blocking channel again
Date: Fri, 13 Mar 2020 07:14:51 +0000
Message-ID: <82435.c598584142@nixpkgs.nixlore.dev>
In-Reply-To: <82435@nixpkgs.nixlore.dev>
References: <82435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82435#issuecomment-598584142
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought the failure is:
```
builder for '/nix/store/5mqkj30x927kvzlx64qym4whm8kg063q-i686-unknown-linux-musl-stage-static-gcc-debug-9.2.0.drv' failed to produce output path '/nix/store/awrybl6dgpcs01yq89vjixacd03hza3h-i686-unknown-linux-musl-stage-static-gcc-debug-9.2.0-lib'
```
but I haven't looked into details yet.

Splitting archs has both advantages and disadvantages.  In this particular platform pair, note that x86_64 users commonly do have some i686 packages.
