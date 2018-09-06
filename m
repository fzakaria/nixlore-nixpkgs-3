From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nspr: 4.19 -> 4.20
Date: Thu, 06 Sep 2018 23:10:24 +0000
Message-ID: <46227.c419270481@nixpkgs.nixlore.dev>
In-Reply-To: <46227@nixpkgs.nixlore.dev>
References: <46227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46227#issuecomment-419270481
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46227&attempt_id=e6421cef-2bae-4637-826c-8af582d54236)

Attempted: nspr

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/2srby665qp6kskms48sfgz2lli50s9zw-nspr-4.20/lib
patching script interpreter paths in /nix/store/2srby665qp6kskms48sfgz2lli50s9zw-nspr-4.20
checking for references to /build in /nix/store/2srby665qp6kskms48sfgz2lli50s9zw-nspr-4.20...
shrinking RPATHs of ELF executables and libraries in /nix/store/sizvz3vqk95n2gchwnvbbjda6wvv0cbh-nspr-4.20-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sizvz3vqk95n2gchwnvbbjda6wvv0cbh-nspr-4.20-dev/lib  /nix/store/sizvz3vqk95n2gchwnvbbjda6wvv0cbh-nspr-4.20-dev/bin
patching script interpreter paths in /nix/store/sizvz3vqk95n2gchwnvbbjda6wvv0cbh-nspr-4.20-dev
/nix/store/sizvz3vqk95n2gchwnvbbjda6wvv0cbh-nspr-4.20-dev/bin/nspr-config: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/sizvz3vqk95n2gchwnvbbjda6wvv0cbh-nspr-4.20-dev...
/nix/store/2srby665qp6kskms48sfgz2lli50s9zw-nspr-4.20
```
