From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ili2c: init at 5.0.0
Date: Tue, 26 Mar 2019 08:37:46 +0000
Message-ID: <56893.c476524963@nixpkgs.nixlore.dev>
In-Reply-To: <56893@nixpkgs.nixlore.dev>
References: <56893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56893#issuecomment-476524963
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/pull/56893/checks?check_run_id=84891442

Why does `aarch64-linux` default to the unfree Oracle JDK instead of (like the other NixOS platforms) to the free OpenJDK?

> https://github.com/NixOS/nixpkgs/pull/56893/checks?check_run_id=84891499

And what's going on in the `x86_64-darwin` build? "`BUILD SUCCESSFUL`", but resulting jar file missing? How comes? (Is it looking in the right directory? `/private/tmp/nix-build-ili2c-4.7.11.drv-0/source/build/jar/ili2c.jar` might not be the same location as `/build/source/build/jar/ili2c.jar`, is/should it?)

Can someone more experienced advise, please?
