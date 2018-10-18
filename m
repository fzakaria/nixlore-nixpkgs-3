From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruby: 2.3.7 -> 2.3.8, 2.4.4 -> 2.4.5, 2.5.1 -> 2.5.2
Date: Thu, 18 Oct 2018 03:14:14 +0000
Message-ID: <48650.c430861144@nixpkgs.nixlore.dev>
In-Reply-To: <48650@nixpkgs.nixlore.dev>
References: <48650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48650#issuecomment-430861144
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48650&attempt_id=aa2583c5-92a5-4f16-a421-ec0980b93079)

Attempted: ruby_2_5, ruby_2_4, ruby_2_3

Partial log (click to expand)
```
shrinking /nix/store/8xrq9fhgx2cg7c7kprgw6qcyaq0j9xya-ruby-2.4.5/lib/ruby/2.4.0/aarch64-linux/ripper.so
shrinking /nix/store/8xrq9fhgx2cg7c7kprgw6qcyaq0j9xya-ruby-2.4.5/lib/ruby/2.4.0/aarch64-linux/socket.so
gzipping man pages under /nix/store/8xrq9fhgx2cg7c7kprgw6qcyaq0j9xya-ruby-2.4.5/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8xrq9fhgx2cg7c7kprgw6qcyaq0j9xya-ruby-2.4.5/lib  /nix/store/8xrq9fhgx2cg7c7kprgw6qcyaq0j9xya-ruby-2.4.5/bin
patching script interpreter paths in /nix/store/8xrq9fhgx2cg7c7kprgw6qcyaq0j9xya-ruby-2.4.5
checking for references to /build in /nix/store/8xrq9fhgx2cg7c7kprgw6qcyaq0j9xya-ruby-2.4.5...
/nix/store/1a6y84bahfj17f61am73a96ipaci80z4-ruby-2.5.2
/nix/store/8xrq9fhgx2cg7c7kprgw6qcyaq0j9xya-ruby-2.4.5
/nix/store/1m2ngn38yv8lk0lgkymb404cp9cpnzxg-ruby-2.3.8
```
