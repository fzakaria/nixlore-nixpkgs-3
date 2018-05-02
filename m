From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnetfilter_conntrack: 1.0.6 -> 1.0.7
Date: Wed, 02 May 2018 21:16:39 +0000
Message-ID: <39884.c386124127@nixpkgs.nixlore.dev>
In-Reply-To: <39884@nixpkgs.nixlore.dev>
References: <39884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39884#issuecomment-386124127
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39884&attempt_id=b9d190b6-183b-4ac1-94dd-d4ac640b64a8)

Attempted: libnetfilter_conntrack

Partial log (click to expand)
```
make[2]: Leaving directory '/build/libnetfilter_conntrack-1.0.7'
make[1]: Leaving directory '/build/libnetfilter_conntrack-1.0.7'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vv9kf92276fbvqsrdhp77460dnffk06m-libnetfilter_conntrack-1.0.7
shrinking /nix/store/vv9kf92276fbvqsrdhp77460dnffk06m-libnetfilter_conntrack-1.0.7/lib/libnetfilter_conntrack.so.3.7.0
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vv9kf92276fbvqsrdhp77460dnffk06m-libnetfilter_conntrack-1.0.7/lib
patching script interpreter paths in /nix/store/vv9kf92276fbvqsrdhp77460dnffk06m-libnetfilter_conntrack-1.0.7
checking for references to /build in /nix/store/vv9kf92276fbvqsrdhp77460dnffk06m-libnetfilter_conntrack-1.0.7...
/nix/store/vv9kf92276fbvqsrdhp77460dnffk06m-libnetfilter_conntrack-1.0.7
```
