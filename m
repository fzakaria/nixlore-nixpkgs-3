From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftshader: init at 2020-03-31
Date: Wed, 01 Apr 2020 01:53:16 +0000
Message-ID: <83874.c606979723@nixpkgs.nixlore.dev>
In-Reply-To: <83874@nixpkgs.nixlore.dev>
References: <83874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83874#issuecomment-606979723
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey I'm currently testing the build of this, it takes very long mostly because it compiles all of *!@^ LLVM. Do you think @expipiplus1 you can make it use Nixpkgs' version of LLVM?

Yikes, I didn't realise!

After a quick search for `LLVM` in `CMakeLists.txt` it doesn't look as though it's *trivial* to use an external LLVM.
