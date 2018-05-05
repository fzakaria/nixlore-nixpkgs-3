From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] way-cooler: renaming commands is not needed anymore
Date: Sat, 05 May 2018 05:10:07 +0000
Message-ID: <39983.c386780013@nixpkgs.nixlore.dev>
In-Reply-To: <39983@nixpkgs.nixlore.dev>
References: <39983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39983#issuecomment-386780013
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39983&attempt_id=6a21e383-3668-411b-a699-24834f19518f)

Attempted: way-cooler

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/ws490xxqd2hgh14hn6gs23rhja31q86f-rust_way-cooler-0.8.0
checking for references to /build in /nix/store/ws490xxqd2hgh14hn6gs23rhja31q86f-rust_way-cooler-0.8.0...
building '/nix/store/p4n35rwqpd9v184q7jydgs1imhvra5jx-way-cooler-with-extensions-0.8.0.drv'...
/nix/store/sl97zxa6ha37a8rprqjc7ypk3p1aw0g7-rust_wc-bg-0.3.0/lib:
link: /nix/store/ws490xxqd2hgh14hn6gs23rhja31q86f-rust_way-cooler-0.8.0/lib/link
/nix/store/6b8fq1dbrlynhglrq0c7fpk8dh6qa9yl-rust_wc-grab-0.3.0/lib:
link: /nix/store/ws490xxqd2hgh14hn6gs23rhja31q86f-rust_way-cooler-0.8.0/lib/link
/nix/store/wxi4zqpfnjw0475317af4f8x413jfjsi-rust_wc-lock-0.2.1/lib:
link: /nix/store/ws490xxqd2hgh14hn6gs23rhja31q86f-rust_way-cooler-0.8.0/lib/link
/nix/store/91fk69pan5kvhsqdgrb9ik47fkqfhdx0-way-cooler-with-extensions-0.8.0
```
