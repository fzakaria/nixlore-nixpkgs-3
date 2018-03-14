From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwdata: 0.309 -> 0.310
Date: Wed, 14 Mar 2018 19:10:58 +0000
Message-ID: <37007.c373141279@nixpkgs.nixlore.dev>
In-Reply-To: <37007@nixpkgs.nixlore.dev>
References: <37007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37007#issuecomment-373141279
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37007&attempt_id=31e083f7-ab98-458d-b732-68eb08eda300)

Attempted: hwdata

Partial log (click to expand)
```
done
mkdir -p -m 755 /nix/store/m4pqcazp9c7nn1kkzi12l9m6hr8drl7v-hwdata-0.310/lib/modprobe.d
install -m 644 -T blacklist.conf /nix/store/m4pqcazp9c7nn1kkzi12l9m6hr8drl7v-hwdata-0.310/lib/modprobe.d/dist-blacklist.conf
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m4pqcazp9c7nn1kkzi12l9m6hr8drl7v-hwdata-0.310
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/m4pqcazp9c7nn1kkzi12l9m6hr8drl7v-hwdata-0.310/lib
patching script interpreter paths in /nix/store/m4pqcazp9c7nn1kkzi12l9m6hr8drl7v-hwdata-0.310
checking for references to /build in /nix/store/m4pqcazp9c7nn1kkzi12l9m6hr8drl7v-hwdata-0.310...
/nix/store/m4pqcazp9c7nn1kkzi12l9m6hr8drl7v-hwdata-0.310
```
