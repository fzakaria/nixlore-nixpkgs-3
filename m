From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruby: 2.3.7 -> 2.3.8, 2.4.4 -> 2.4.5, 2.5.1 -> 2.5.2
Date: Thu, 18 Oct 2018 03:17:16 +0000
Message-ID: <48650.c430861609@nixpkgs.nixlore.dev>
In-Reply-To: <48650@nixpkgs.nixlore.dev>
References: <48650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48650#issuecomment-430861609
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48650&attempt_id=8396e17e-5ce5-42e9-8bd3-57d4161ee054)

Attempted: ruby_2_5, ruby_2_4, ruby_2_3

Partial log (click to expand)
```
shrinking /nix/store/fpv0gilf7m6fxr66q2vr15k0jkcxa0hh-ruby-2.5.2/lib/ruby/2.5.0/x86_64-linux/enc/iso_8859_5.so
shrinking /nix/store/fpv0gilf7m6fxr66q2vr15k0jkcxa0hh-ruby-2.5.2/bin/ruby
gzipping man pages under /nix/store/fpv0gilf7m6fxr66q2vr15k0jkcxa0hh-ruby-2.5.2/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fpv0gilf7m6fxr66q2vr15k0jkcxa0hh-ruby-2.5.2/lib  /nix/store/fpv0gilf7m6fxr66q2vr15k0jkcxa0hh-ruby-2.5.2/bin
patching script interpreter paths in /nix/store/fpv0gilf7m6fxr66q2vr15k0jkcxa0hh-ruby-2.5.2
checking for references to /build in /nix/store/fpv0gilf7m6fxr66q2vr15k0jkcxa0hh-ruby-2.5.2...
/nix/store/fpv0gilf7m6fxr66q2vr15k0jkcxa0hh-ruby-2.5.2
/nix/store/8bklfy1zk7vlira58zpl92sazsxs7zaw-ruby-2.4.5
/nix/store/7kl66rq544991ds555gz8x62k36wyac5-ruby-2.3.8
```
