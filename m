From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hashcat: 4.2.1 -> 5.0.0
Date: Sat, 17 Nov 2018 20:46:41 +0000
Message-ID: <50523.c439646433@nixpkgs.nixlore.dev>
In-Reply-To: <50523@nixpkgs.nixlore.dev>
References: <50523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50523#issuecomment-439646433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50523&attempt_id=b9b2d41b-6e23-4864-8a77-fc1450f90769)

Attempted: hashcat

Partial log (click to expand)
```
install -m 755 hashcat                                   /nix/store/q30wzh78c76bffy8pkykhncr72vx2glj-hashcat-5.0.0/bin/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q30wzh78c76bffy8pkykhncr72vx2glj-hashcat-5.0.0
shrinking /nix/store/q30wzh78c76bffy8pkykhncr72vx2glj-hashcat-5.0.0/bin/hashcat
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q30wzh78c76bffy8pkykhncr72vx2glj-hashcat-5.0.0/bin
patching script interpreter paths in /nix/store/q30wzh78c76bffy8pkykhncr72vx2glj-hashcat-5.0.0
/nix/store/q30wzh78c76bffy8pkykhncr72vx2glj-hashcat-5.0.0/share/doc/hashcat/extra/tab_completion/install: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/q30wzh78c76bffy8pkykhncr72vx2glj-hashcat-5.0.0...
/nix/store/q30wzh78c76bffy8pkykhncr72vx2glj-hashcat-5.0.0
```
