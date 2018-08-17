From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gegl_0_4: 0.4.4 -> 0.4.6
Date: Fri, 17 Aug 2018 11:11:46 +0000
Message-ID: <45227.c413833616@nixpkgs.nixlore.dev>
In-Reply-To: <45227@nixpkgs.nixlore.dev>
References: <45227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45227#issuecomment-413833616
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45227&attempt_id=9c3ad275-11fd-4ef4-ae5c-738e381a20e1)

Attempted: gimp

Partial log (click to expand)
```


Error: GIMP configuration failed.

  - Error: missing dependency glib-networking
      *** Test for glib-networking failed. This is required.

See the file 'INSTALL' for more help.
builder for '/nix/store/rnk59959ns80bp50k7afr740jfmzkffk-gimp-2.10.4.drv' failed with exit code 1
error: build of '/nix/store/rnk59959ns80bp50k7afr740jfmzkffk-gimp-2.10.4.drv' failed
```
