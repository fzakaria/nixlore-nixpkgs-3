From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apr: 1.6.3 -> 1.6.5
Date: Fri, 21 Sep 2018 01:11:03 +0000
Message-ID: <47091.c423382169@nixpkgs.nixlore.dev>
In-Reply-To: <47091@nixpkgs.nixlore.dev>
References: <47091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47091#issuecomment-423382169
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47091&attempt_id=ecac5244-13d9-4c5f-855d-6e317057e955)

Attempted: apr

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/hk42imkv9j3zvrmkl9avgw7a4ybcwhpj-apr-1.6.5
checking for references to /build in /nix/store/hk42imkv9j3zvrmkl9avgw7a4ybcwhpj-apr-1.6.5...
shrinking RPATHs of ELF executables and libraries in /nix/store/vwv7k47wb3cx1g9zzs4wnkqhv11273j0-apr-1.6.5-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vwv7k47wb3cx1g9zzs4wnkqhv11273j0-apr-1.6.5-dev/lib  /nix/store/vwv7k47wb3cx1g9zzs4wnkqhv11273j0-apr-1.6.5-dev/bin
patching script interpreter paths in /nix/store/vwv7k47wb3cx1g9zzs4wnkqhv11273j0-apr-1.6.5-dev
/nix/store/vwv7k47wb3cx1g9zzs4wnkqhv11273j0-apr-1.6.5-dev/share/build/mkdir.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/vwv7k47wb3cx1g9zzs4wnkqhv11273j0-apr-1.6.5-dev/bin/apr-1-config: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/vwv7k47wb3cx1g9zzs4wnkqhv11273j0-apr-1.6.5-dev...
/nix/store/hk42imkv9j3zvrmkl9avgw7a4ybcwhpj-apr-1.6.5
```
