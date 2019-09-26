From: "esclear" <esclear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Cura update
Date: Thu, 26 Sep 2019 08:47:31 +0000
Message-ID: <69435.c535405667@nixpkgs.nixlore.dev>
In-Reply-To: <69435@nixpkgs.nixlore.dev>
References: <69435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69435#issuecomment-535405667
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I already had the library updates committed when I ran `nix-review wip`.
I'll try to debug the libarcus build fail.

Okay, I get the following build output from `libarcus`:

Build output
```text
  CMake Error at cmake_install.cmake:55 (file):
    file INSTALL cannot copy file "/build/source/build/Arcus.so" to
    "/nix/store/k0igqpz995nmxwf6piyd5jjpcc7gcnyc-python3-3.7.4/lib/python3.7/site-packages/Arcus.so".
```
I'm new to nixos, so I'm not sure yet, how to fix the problem, although it is not obvious to me, how (or whether at all) the commit you linked and the build fail are related.

Do you have any ideas how to fix it?
