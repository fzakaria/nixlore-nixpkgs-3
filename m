From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aespipe: 2.4e -> 2.4f
Date: Tue, 08 Oct 2019 15:40:39 +0000
Message-ID: <70547.c539574213@nixpkgs.nixlore.dev>
In-Reply-To: <70547@nixpkgs.nixlore.dev>
References: <70547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70547#issuecomment-539574213
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog from archive:

> aespipe-v2.4f     October 2 2019
>     - Fixed configure script mis-detection of "labels need underline
>       prefix" on Fedora. Fix from Jiri Hladky.
>     - Added configure script autodetection for x86/amd64 -fno-pie compile
>       and -no-pie linker flags. These are needed when compiler/linker
>       produces position independent executable (PIE) by default.
