From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmapshack: 1.10.0 -> 1.11.1
Date: Fri, 20 Apr 2018 07:54:46 +0000
Message-ID: <39193.c383014761@nixpkgs.nixlore.dev>
In-Reply-To: <39193@nixpkgs.nixlore.dev>
References: <39193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39193#issuecomment-383014761
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39193&attempt_id=60b0da0b-6a2d-4463-bb87-69169671e2a9)

Attempted: qmapshack

Partial log (click to expand)
```
                  int16 *pspecial);
                  ^~~~~
                  int
/build/hdf-4.2.13/hdf/src/hfile.h:274:7: error: unknown type name 'uint16'
       uint16      maxref;       /* highest ref in this file */
       ^~~~~~
building of '/nix/store/i5jnsjnjf02gn92g3k89z9khb58wg2s4-hdf-4.2.13.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/w0d728049lfwcb21wvni4i10r9yyr9fd-gdal-2.2.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/h5dmm7lzkj0jk6cnbv60rhrl0fqf00si-qmapshack-1.11.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/h5dmm7lzkj0jk6cnbv60rhrl0fqf00si-qmapshack-1.11.1.drv' failed
```
