From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curlcpp: 1.0 -> 1.1
Date: Fri, 13 Jul 2018 11:27:04 +0000
Message-ID: <43474.c404806131@nixpkgs.nixlore.dev>
In-Reply-To: <43474@nixpkgs.nixlore.dev>
References: <43474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43474#issuecomment-404806131
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43474&attempt_id=8aa42007-641a-446f-b12b-27e22d21e42c)

Attempted: curlcpp

Partial log (click to expand)
```
-- Installing: /nix/store/shcnmd8zvapiws4sixiqkhgsrhrvpv7k-curlcpp-1.1/include/curl_share.h
-- Installing: /nix/store/shcnmd8zvapiws4sixiqkhgsrhrvpv7k-curlcpp-1.1/include/curl_utility.h
-- Installing: /nix/store/shcnmd8zvapiws4sixiqkhgsrhrvpv7k-curlcpp-1.1/lib/libcurlcpp.a
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/shcnmd8zvapiws4sixiqkhgsrhrvpv7k-curlcpp-1.1
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/shcnmd8zvapiws4sixiqkhgsrhrvpv7k-curlcpp-1.1/lib
patching script interpreter paths in /nix/store/shcnmd8zvapiws4sixiqkhgsrhrvpv7k-curlcpp-1.1
checking for references to /build in /nix/store/shcnmd8zvapiws4sixiqkhgsrhrvpv7k-curlcpp-1.1...
/nix/store/shcnmd8zvapiws4sixiqkhgsrhrvpv7k-curlcpp-1.1
```
