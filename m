From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc-{8.2.2,8.4.3}: "useLLVM" when target is musl as well
Date: Sat, 23 Jun 2018 18:39:30 +0000
Message-ID: <42455.c399699844@nixpkgs.nixlore.dev>
In-Reply-To: <42455@nixpkgs.nixlore.dev>
References: <42455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42455#issuecomment-399699844
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building packages (including "hello") seems to run into problems,
but this is a start!

Here's the error when trying to build "hello": https://gist.github.com/09a713cf27a317a9667831a95e4a1483

Oh! ghc843 doesn't have the fixes introduced with https://github.com/NixOS/nixpkgs/pull/37598 .  Let's see how 822 does...
