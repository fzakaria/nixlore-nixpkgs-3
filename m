From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinyproxy: init at 1.8.4
Date: Thu, 02 Aug 2018 11:58:03 +0000
Message-ID: <44342.c409901576@nixpkgs.nixlore.dev>
In-Reply-To: <44342@nixpkgs.nixlore.dev>
References: <44342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44342#issuecomment-409901576
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44342&attempt_id=16a053f6-37ae-4402-9ede-09e7a77a234b)

Attempted: tinyproxy

Partial log (click to expand)
```
a2x: ERROR: "xsltproc"  --stringparam callout.graphics 0 --stringparam navig.graphics 0 --stringparam admon.textlabel 1 --stringparam admon.graphics 0  "/nix/store/k4ppgng6ccadfbij08r8dp551azz5p3q-asciidoc-8.6.9/etc/asciidoc/docbook-xsl/manpage.xsl" "/build/source/docs/man5/tinyproxy.conf.xml" returned non-zero exit status 5
make[3]: *** [Makefile:522: tinyproxy.conf.5] Error 1
make[3]: Leaving directory '/build/source/docs/man5'
make[2]: *** [Makefile:342: all-recursive] Error 1
make[2]: Leaving directory '/build/source/docs'
make[1]: *** [Makefile:392: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:333: all] Error 2
builder for '/nix/store/2411syid1dx7wagl26sr9jnwq6y1dicr-tinyproxy-1.8.4.drv' failed with exit code 2
error: build of '/nix/store/2411syid1dx7wagl26sr9jnwq6y1dicr-tinyproxy-1.8.4.drv' failed
```
