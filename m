From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ruby: 2.3.6 -> 2.3.7, 2.4.3 -> 2.4.4, 2.5.0 -> 2.5.1
Date: Fri, 04 May 2018 21:01:56 +0000
Message-ID: <39928.c386734123@nixpkgs.nixlore.dev>
In-Reply-To: <39928@nixpkgs.nixlore.dev>
References: <39928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39928#issuecomment-386734123
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39928&attempt_id=5529d65b-7d9f-4fc7-9d69-929c14071116)

Attempted: ruby_2_3, ruby_2_4, ruby_2_5

Partial log (click to expand)
```
shrinking /nix/store/7shrvbzy1z9ylc60yi4dacajq5xq0b50-ruby-2.4.4/lib/ruby/2.4.0/aarch64-linux/ripper.so
shrinking /nix/store/7shrvbzy1z9ylc60yi4dacajq5xq0b50-ruby-2.4.4/lib/ruby/2.4.0/aarch64-linux/socket.so
gzipping man pages under /nix/store/7shrvbzy1z9ylc60yi4dacajq5xq0b50-ruby-2.4.4/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7shrvbzy1z9ylc60yi4dacajq5xq0b50-ruby-2.4.4/lib  /nix/store/7shrvbzy1z9ylc60yi4dacajq5xq0b50-ruby-2.4.4/bin
patching script interpreter paths in /nix/store/7shrvbzy1z9ylc60yi4dacajq5xq0b50-ruby-2.4.4
checking for references to /build in /nix/store/7shrvbzy1z9ylc60yi4dacajq5xq0b50-ruby-2.4.4...
/nix/store/3i4x85p7sf1pb07kgasj19mjs2n3mgmk-ruby-2.3.7
/nix/store/7shrvbzy1z9ylc60yi4dacajq5xq0b50-ruby-2.4.4
/nix/store/876kfpdfr351k7yxcmz6f95z9jlp66xr-ruby-2.5.1
```
