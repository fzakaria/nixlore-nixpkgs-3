From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] "libiconv" fixes re:musl
Date: Mon, 26 Mar 2018 02:29:55 +0000
Message-ID: <37835.c376029149@nixpkgs.nixlore.dev>
In-Reply-To: <37835@nixpkgs.nixlore.dev>
References: <37835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37835#issuecomment-376029149
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37835&attempt_id=4f264e8b-cef0-46c6-9979-b732d06fdc66)

Attempted: gettext, glib, man-db

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/79c4a4yhlq72sayw3i98rf5r22j3qs35-man-db-2.7.5
checking for references to /build in /nix/store/79c4a4yhlq72sayw3i98rf5r22j3qs35-man-db-2.7.5...
moving /nix/store/79c4a4yhlq72sayw3i98rf5r22j3qs35-man-db-2.7.5/sbin/* to /nix/store/79c4a4yhlq72sayw3i98rf5r22j3qs35-man-db-2.7.5/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/qaikhsl0mpn5iwls9k4kvja5qrs9yx1h-man-db-2.7.5-doc
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qaikhsl0mpn5iwls9k4kvja5qrs9yx1h-man-db-2.7.5-doc
checking for references to /build in /nix/store/qaikhsl0mpn5iwls9k4kvja5qrs9yx1h-man-db-2.7.5-doc...
/nix/store/6iwz2pqaaycznylbi38vk0yk2fhyvh3s-gettext-0.19.8
/nix/store/hxf2ldpzrj1a0an7ln8k2bgcllw76jzl-glib-2.56.0
/nix/store/79c4a4yhlq72sayw3i98rf5r22j3qs35-man-db-2.7.5
```
