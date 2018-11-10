From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.35 -> 2.4.37
Date: Sat, 10 Nov 2018 17:31:41 +0000
Message-ID: <50193.c437601066@nixpkgs.nixlore.dev>
In-Reply-To: <50193@nixpkgs.nixlore.dev>
References: <50193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50193#issuecomment-437601066
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50193&attempt_id=4624f369-dd58-4ae9-8627-1d356d0aa512)

Attempted: apacheHttpd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/7rdh8v94yq880qhlf4490fbgn3rdw8xq-apache-httpd-2.4.37-man
gzipping man pages under /nix/store/7rdh8v94yq880qhlf4490fbgn3rdw8xq-apache-httpd-2.4.37-man/share/man/
strip is /nix/store/xzn29jrdk6czmx5qai15v6hwsrxviw4c-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/7rdh8v94yq880qhlf4490fbgn3rdw8xq-apache-httpd-2.4.37-man
checking for references to /build in /nix/store/7rdh8v94yq880qhlf4490fbgn3rdw8xq-apache-httpd-2.4.37-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/n0gchcbzx566k1q2p0x4n8sswr153j19-apache-httpd-2.4.37-doc
strip is /nix/store/xzn29jrdk6czmx5qai15v6hwsrxviw4c-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/n0gchcbzx566k1q2p0x4n8sswr153j19-apache-httpd-2.4.37-doc
checking for references to /build in /nix/store/n0gchcbzx566k1q2p0x4n8sswr153j19-apache-httpd-2.4.37-doc...
/nix/store/cnhingkahdyw0hgibzpzmzkh86iyc43a-apache-httpd-2.4.37
```
