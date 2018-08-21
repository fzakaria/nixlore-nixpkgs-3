From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lensfun: 0.3.2 -> 0.3.95
Date: Tue, 21 Aug 2018 08:55:32 +0000
Message-ID: <43754.c414602045@nixpkgs.nixlore.dev>
In-Reply-To: <43754@nixpkgs.nixlore.dev>
References: <43754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43754#issuecomment-414602045
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43754&attempt_id=d628f11c-49b4-49fd-b161-911833ce9229)

Attempted: gimpPlugins.ufraw

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/pjcmnpnbc5v69f22ls9wkisjvbvaazpm-ufraw-0.22/bin
patching script interpreter paths in /nix/store/pjcmnpnbc5v69f22ls9wkisjvbvaazpm-ufraw-0.22
checking for references to /build in /nix/store/pjcmnpnbc5v69f22ls9wkisjvbvaazpm-ufraw-0.22...
shrinking RPATHs of ELF executables and libraries in /nix/store/dis58cyx0hclrkxzhz0lk40wqws8ii4i-ufraw-0.22-gimpPlugin
shrinking /nix/store/dis58cyx0hclrkxzhz0lk40wqws8ii4i-ufraw-0.22-gimpPlugin/lib/gimp/2.0/plug-ins/ufraw-gimp
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dis58cyx0hclrkxzhz0lk40wqws8ii4i-ufraw-0.22-gimpPlugin/lib
patching script interpreter paths in /nix/store/dis58cyx0hclrkxzhz0lk40wqws8ii4i-ufraw-0.22-gimpPlugin
checking for references to /build in /nix/store/dis58cyx0hclrkxzhz0lk40wqws8ii4i-ufraw-0.22-gimpPlugin...
/nix/store/dis58cyx0hclrkxzhz0lk40wqws8ii4i-ufraw-0.22-gimpPlugin
```
