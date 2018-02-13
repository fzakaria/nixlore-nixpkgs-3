From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: remove unsupported versions
Date: Tue, 13 Feb 2018 17:29:43 +0000
Message-ID: <34927.c365341413@nixpkgs.nixlore.dev>
In-Reply-To: <34927@nixpkgs.nixlore.dev>
References: <34927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34927#issuecomment-365341413
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34927&attempt_id=19e7de60-ceef-48ee-9b0f-4c2729790d07)

Partial log (click to expand)
```
shrinking /nix/store/77cnwanxlf9jqzysm9kxmmjmbbqlvp1y-ruby-2.4.3/lib/ruby/2.4.0/x86_64-linux/gdbm.so
shrinking /nix/store/77cnwanxlf9jqzysm9kxmmjmbbqlvp1y-ruby-2.4.3/lib/ruby/2.4.0/x86_64-linux/digest.so
shrinking /nix/store/77cnwanxlf9jqzysm9kxmmjmbbqlvp1y-ruby-2.4.3/lib/ruby/2.4.0/x86_64-linux/fcntl.so
shrinking /nix/store/77cnwanxlf9jqzysm9kxmmjmbbqlvp1y-ruby-2.4.3/lib/libruby.so.2.4.3
gzipping man pages under /nix/store/77cnwanxlf9jqzysm9kxmmjmbbqlvp1y-ruby-2.4.3/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/77cnwanxlf9jqzysm9kxmmjmbbqlvp1y-ruby-2.4.3/lib  /nix/store/77cnwanxlf9jqzysm9kxmmjmbbqlvp1y-ruby-2.4.3/bin 
patching script interpreter paths in /nix/store/77cnwanxlf9jqzysm9kxmmjmbbqlvp1y-ruby-2.4.3
checking for references to /tmp/nix-build-ruby-2.4.3.drv-0 in /nix/store/77cnwanxlf9jqzysm9kxmmjmbbqlvp1y-ruby-2.4.3...
/nix/store/77cnwanxlf9jqzysm9kxmmjmbbqlvp1y-ruby-2.4.3
```
