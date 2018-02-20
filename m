From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pango: maintenance 1.40.11 -> 1.40.12
Date: Tue, 20 Feb 2018 20:05:27 +0000
Message-ID: <35237.c367102266@nixpkgs.nixlore.dev>
In-Reply-To: <35237@nixpkgs.nixlore.dev>
References: <35237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35237#issuecomment-367102266
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35237&attempt_id=dad29a03-e487-4749-b8e5-d0ba723ba2b1)

Partial log (click to expand)
```
shrinking /nix/store/pdy1li3wn49qgghmp6vrrl4gzq3lahqq-pango-1.40.12/lib/libpango-1.0.so.0.4000.12
shrinking /nix/store/pdy1li3wn49qgghmp6vrrl4gzq3lahqq-pango-1.40.12/lib/libpangoft2-1.0.so.0.4000.12
shrinking /nix/store/pdy1li3wn49qgghmp6vrrl4gzq3lahqq-pango-1.40.12/lib/libpangoxft-1.0.so.0.4000.12
shrinking /nix/store/pdy1li3wn49qgghmp6vrrl4gzq3lahqq-pango-1.40.12/lib/libpangocairo-1.0.so.0.4000.12
stripping (with flags -S) in /nix/store/pdy1li3wn49qgghmp6vrrl4gzq3lahqq-pango-1.40.12/lib
patching script interpreter paths in /nix/store/pdy1li3wn49qgghmp6vrrl4gzq3lahqq-pango-1.40.12
checking for references to /build in /nix/store/pdy1li3wn49qgghmp6vrrl4gzq3lahqq-pango-1.40.12...
shrinking RPATHs of ELF executables and libraries in /nix/store/qsblqn39843s0cwqdzybzhxxghxl8y3p-pango-1.40.12-devdoc
patching script interpreter paths in /nix/store/qsblqn39843s0cwqdzybzhxxghxl8y3p-pango-1.40.12-devdoc
checking for references to /build in /nix/store/qsblqn39843s0cwqdzybzhxxghxl8y3p-pango-1.40.12-devdoc...
```
