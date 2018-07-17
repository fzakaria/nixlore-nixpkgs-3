From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whois: 5.3.1 -> 5.3.2
Date: Tue, 17 Jul 2018 02:49:08 +0000
Message-ID: <43649.c405442659@nixpkgs.nixlore.dev>
In-Reply-To: <43649@nixpkgs.nixlore.dev>
References: <43649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43649#issuecomment-405442659
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43649&attempt_id=7be6f918-f233-48ce-ac80-5d1c05a92352)

Attempted: whois

Partial log (click to expand)
```
install -m 0644 whois.conf.5 /nix/store/l313w7ms51ms0yydxsfmvpfdbc7lxlil-whois-5.3.2/share/man/man5/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l313w7ms51ms0yydxsfmvpfdbc7lxlil-whois-5.3.2
shrinking /nix/store/l313w7ms51ms0yydxsfmvpfdbc7lxlil-whois-5.3.2/bin/whois
gzipping man pages under /nix/store/l313w7ms51ms0yydxsfmvpfdbc7lxlil-whois-5.3.2/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l313w7ms51ms0yydxsfmvpfdbc7lxlil-whois-5.3.2/bin
patching script interpreter paths in /nix/store/l313w7ms51ms0yydxsfmvpfdbc7lxlil-whois-5.3.2
checking for references to /build in /nix/store/l313w7ms51ms0yydxsfmvpfdbc7lxlil-whois-5.3.2...
/nix/store/l313w7ms51ms0yydxsfmvpfdbc7lxlil-whois-5.3.2
```
