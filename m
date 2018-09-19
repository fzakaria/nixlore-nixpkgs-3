From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] llvm7
Date: Wed, 19 Sep 2018 13:15:51 +0000
Message-ID: <46888.c422799037@nixpkgs.nixlore.dev>
In-Reply-To: <46888@nixpkgs.nixlore.dev>
References: <46888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46888#issuecomment-422799037
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46888&attempt_id=5d3eea83-45e2-4408-bbb7-4ea54b749564)

Attempted: llvm-manpages

Partial log (click to expand)
```
-- Installing: /nix/store/gcnjmmkwj87m4ga484lg1rkm70g8gb9v-llvm-manpages-5.0.2/share/man/man1/llvm-dwarfdump.1
-- Installing: /nix/store/gcnjmmkwj87m4ga484lg1rkm70g8gb9v-llvm-manpages-5.0.2/share/man/man1/llvm-config.1
-- Installing: /nix/store/gcnjmmkwj87m4ga484lg1rkm70g8gb9v-llvm-manpages-5.0.2/share/man/man1/llvm-link.1
-- Installing: /nix/store/gcnjmmkwj87m4ga484lg1rkm70g8gb9v-llvm-manpages-5.0.2/share/man/man1/llvm-dis.1
make: Leaving directory '/private/tmp/nix-build-llvm-manpages-5.0.2.drv-0/llvm/build/docs'
post-installation fixup
gzipping man pages under /nix/store/gcnjmmkwj87m4ga484lg1rkm70g8gb9v-llvm-manpages-5.0.2/share/man/
strip is /nix/store/2ws9cmamvr7xyvdg4d2nnd1bmr1zjrrq-bootstrap-tools/bin/strip
patching script interpreter paths in /nix/store/gcnjmmkwj87m4ga484lg1rkm70g8gb9v-llvm-manpages-5.0.2
/nix/store/gcnjmmkwj87m4ga484lg1rkm70g8gb9v-llvm-manpages-5.0.2
```
