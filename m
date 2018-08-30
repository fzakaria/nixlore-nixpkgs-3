From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: Re-add reverted Nix 2 syntax features
Date: Thu, 30 Aug 2018 16:32:18 +0000
Message-ID: <37693.c417383052@nixpkgs.nixlore.dev>
In-Reply-To: <37693@nixpkgs.nixlore.dev>
References: <37693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37693#issuecomment-417383052
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37693&attempt_id=09c5f353-2090-49d2-a9dd-43c26eb5654e)

Attempted: gmic

Partial log (click to expand)
```

Error: GIMP configuration failed.

  - Error: missing dependency glib-networking
      *** Test for glib-networking failed. This is required.

See the file 'INSTALL' for more help.
builder for '/nix/store/yw5x5i488khagcr3f7ixidxndl493849-gimp-2.10.6.drv' failed with exit code 1
cannot build derivation '/nix/store/wp9dd94908i4r0ajvka7j9gvhlxc0g2r-gmic-2.2.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/wp9dd94908i4r0ajvka7j9gvhlxc0g2r-gmic-2.2.2.drv' failed
```
