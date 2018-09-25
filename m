From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.34 -> 2.4.35
Date: Tue, 25 Sep 2018 14:53:03 +0000
Message-ID: <47328.c424376575@nixpkgs.nixlore.dev>
In-Reply-To: <47328@nixpkgs.nixlore.dev>
References: <47328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47328#issuecomment-424376575
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47328&attempt_id=65edff0d-85fa-4131-a6b7-79d7d1e2266e)

Attempted: apacheHttpd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/glx141kn3mg4kghfqz038syfb1i55a0f-apache-httpd-2.4.35-man
gzipping man pages under /nix/store/glx141kn3mg4kghfqz038syfb1i55a0f-apache-httpd-2.4.35-man/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/glx141kn3mg4kghfqz038syfb1i55a0f-apache-httpd-2.4.35-man
checking for references to /build in /nix/store/glx141kn3mg4kghfqz038syfb1i55a0f-apache-httpd-2.4.35-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/k7lz1hg19v11hgrpcdw0r8yfw83fv7zs-apache-httpd-2.4.35-doc
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/k7lz1hg19v11hgrpcdw0r8yfw83fv7zs-apache-httpd-2.4.35-doc
checking for references to /build in /nix/store/k7lz1hg19v11hgrpcdw0r8yfw83fv7zs-apache-httpd-2.4.35-doc...
/nix/store/1kzjmjvjm4jk0icdywqp5zmvgz88f24s-apache-httpd-2.4.35
```
