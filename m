From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] apacheHttpd: 2.4.34 -> 2.4.35
Date: Thu, 11 Oct 2018 21:50:28 +0000
Message-ID: <48237.c429131126@nixpkgs.nixlore.dev>
In-Reply-To: <48237@nixpkgs.nixlore.dev>
References: <48237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48237#issuecomment-429131126
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48237&attempt_id=7e75878f-451a-484c-8e08-6cb343685ca2)

Attempted: apacheHttpd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/1sm3jg993w3h317bmrm5igc9jv21gn0v-apache-httpd-2.4.35-man
gzipping man pages under /nix/store/1sm3jg993w3h317bmrm5igc9jv21gn0v-apache-httpd-2.4.35-man/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/1sm3jg993w3h317bmrm5igc9jv21gn0v-apache-httpd-2.4.35-man
checking for references to /build in /nix/store/1sm3jg993w3h317bmrm5igc9jv21gn0v-apache-httpd-2.4.35-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/108hvmjhckx5dbkm5r8z48spfv92v5dh-apache-httpd-2.4.35-doc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/108hvmjhckx5dbkm5r8z48spfv92v5dh-apache-httpd-2.4.35-doc
checking for references to /build in /nix/store/108hvmjhckx5dbkm5r8z48spfv92v5dh-apache-httpd-2.4.35-doc...
/nix/store/hbkkg8vk28rdiblx4j2rmcbhz5wkn0ar-apache-httpd-2.4.35
```
