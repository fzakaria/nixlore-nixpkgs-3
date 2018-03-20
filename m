From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.29 -> 2.4.32
Date: Tue, 20 Mar 2018 04:39:05 +0000
Message-ID: <37406.c374472261@nixpkgs.nixlore.dev>
In-Reply-To: <37406@nixpkgs.nixlore.dev>
References: <37406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37406#issuecomment-374472261
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37406&attempt_id=c0a6b274-d98a-4dac-a175-faac9aaea560)

Attempted: apacheHttpd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/qq4mp8nw2mzql3bxj9ci2j2p3pdf7k61-apache-httpd-2.4.32-man
gzipping man pages under /nix/store/qq4mp8nw2mzql3bxj9ci2j2p3pdf7k61-apache-httpd-2.4.32-man/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/qq4mp8nw2mzql3bxj9ci2j2p3pdf7k61-apache-httpd-2.4.32-man
checking for references to /build in /nix/store/qq4mp8nw2mzql3bxj9ci2j2p3pdf7k61-apache-httpd-2.4.32-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/dc3cvmxvwhfpwrn0rywhq5q0jzl5vv6a-apache-httpd-2.4.32-doc
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/dc3cvmxvwhfpwrn0rywhq5q0jzl5vv6a-apache-httpd-2.4.32-doc
checking for references to /build in /nix/store/dc3cvmxvwhfpwrn0rywhq5q0jzl5vv6a-apache-httpd-2.4.32-doc...
/nix/store/jqy7a2lm1zlq16al63hl6v66hvlgvw6i-apache-httpd-2.4.32
```
