From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.34 -> 2.4.35
Date: Tue, 25 Sep 2018 14:50:33 +0000
Message-ID: <47328.c424375463@nixpkgs.nixlore.dev>
In-Reply-To: <47328@nixpkgs.nixlore.dev>
References: <47328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47328#issuecomment-424375463
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47328&attempt_id=e0878588-1651-4d8d-9ab9-49f6e17bb8cb)

Attempted: apacheHttpd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/5k7fhnica7ylrvsl46jlyp8jcsqf0abg-apache-httpd-2.4.35-man
gzipping man pages under /nix/store/5k7fhnica7ylrvsl46jlyp8jcsqf0abg-apache-httpd-2.4.35-man/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5k7fhnica7ylrvsl46jlyp8jcsqf0abg-apache-httpd-2.4.35-man
checking for references to /build in /nix/store/5k7fhnica7ylrvsl46jlyp8jcsqf0abg-apache-httpd-2.4.35-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/327g2ib8igvmj6qvhjc9250xdc8z54mm-apache-httpd-2.4.35-doc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/327g2ib8igvmj6qvhjc9250xdc8z54mm-apache-httpd-2.4.35-doc
checking for references to /build in /nix/store/327g2ib8igvmj6qvhjc9250xdc8z54mm-apache-httpd-2.4.35-doc...
/nix/store/a9cbndza1f3k9hg812qz0dr7f205j5wz-apache-httpd-2.4.35
```
