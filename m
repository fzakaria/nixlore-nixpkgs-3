From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "emulator" function to systems
Date: Wed, 14 Nov 2018 04:13:11 +0000
Message-ID: <50212.c438531272@nixpkgs.nixlore.dev>
In-Reply-To: <50212@nixpkgs.nixlore.dev>
References: <50212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50212#issuecomment-438531272
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50212&attempt_id=a014c17b-c520-45ce-81b9-dd41559f6a81)

Attempted: qemu, talloc

Partial log (click to expand)
```
find: '/nix/store/8ikj8qfg5dmmzja38pnag2ia4j7l33av-qemu-3.0.0-ga': No such file or directory
find: '/nix/store/8ikj8qfg5dmmzja38pnag2ia4j7l33av-qemu-3.0.0-ga': No such file or directory
find: '/nix/store/8ikj8qfg5dmmzja38pnag2ia4j7l33av-qemu-3.0.0-ga': No such file or directory
find: '/nix/store/8ikj8qfg5dmmzja38pnag2ia4j7l33av-qemu-3.0.0-ga': No such file or directory
find: '/nix/store/8ikj8qfg5dmmzja38pnag2ia4j7l33av-qemu-3.0.0-ga': No such file or directory
find: '/nix/store/8ikj8qfg5dmmzja38pnag2ia4j7l33av-qemu-3.0.0-ga': No such file or directory
find: '/nix/store/8ikj8qfg5dmmzja38pnag2ia4j7l33av-qemu-3.0.0-ga': No such file or directory
find: '/nix/store/8ikj8qfg5dmmzja38pnag2ia4j7l33av-qemu-3.0.0-ga': No such file or directory
/nix/store/6wnyr7qpcihmi725548z7m2v6m68j51b-qemu-3.0.0
/nix/store/aaq57h07ph8fxj1aqlwhzpwhszwqjmzr-talloc-2.1.14
```
