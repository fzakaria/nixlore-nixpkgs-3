From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains rider: backend on .Net Core support
Date: Wed, 29 Jul 2020 20:25:33 +0000
Message-ID: <86227.c665907728@nixpkgs.nixlore.dev>
In-Reply-To: <86227@nixpkgs.nixlore.dev>
References: <86227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86227#issuecomment-665907728
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Elyhaka 
From the crash log output you posted, 
```
-----
JRE 1.8.0_242-b08 amd64 by Oracle Corporation
/nix/store/fdhw5sn9344w499n16jkwid7w110zrjc-openjdk-8u242-b08/lib/openjdk/jre
```

In the about dialogue of rider version from this pull request I get
```
Runtime version: 11.0.6-internal+0-adhoc..source amd64
VM: OpenJDK 64-Bit Server VM by JetBrains s.r.o
```

It looks like you are using a different version of the jre dependency. Is the new dependency version maybe missing in the overlay?
