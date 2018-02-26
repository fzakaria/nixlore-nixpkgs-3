From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: Clean up platform conditionals
Date: Mon, 26 Feb 2018 17:49:24 +0000
Message-ID: <35450.c368587832@nixpkgs.nixlore.dev>
In-Reply-To: <35450@nixpkgs.nixlore.dev>
References: <35450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35450#issuecomment-368587832
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35450&attempt_id=f9e428fd-5dec-4be7-bbf9-c4d7162f60a5)

Partial log (click to expand)
```
checking for lftp... no
checking for ftp... no
checking headful support... include support for both headful and headless
configure: Found potential Boot JDK using configure arguments
configure: Potential Boot JDK found at /nix/store/g436csvys387lx4imxgwq85rw0rmrrhk-openjdk-bootstrap/lib/openjdk is incorrect JDK version (./common/autoconf/generated-configure.sh: line 11397: /nix/store/g436csvys387lx4imxgwq85rw0rmrrhk-openjdk-bootstrap/lib/openjdk/bin/java: No such file or directory); ignoring
configure: (Your Boot JDK must be version 7 or 8)
configure: error: The path given by --with-boot-jdk does not contain a valid Boot JDK
configure exiting with result code 1
builder for ‘/nix/store/zapvp47dljw48cyfq3v3msh0rm10yy3y-openjdk-8u172b02.drv’ failed with exit code 1
error: build of ‘/nix/store/zapvp47dljw48cyfq3v3msh0rm10yy3y-openjdk-8u172b02.drv’ failed
```
