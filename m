From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjpeg: disable tests for aarch64 linux
Date: Thu, 08 Aug 2019 12:09:40 +0000
Message-ID: <65926.c519491491@nixpkgs.nixlore.dev>
In-Reply-To: <65926@nixpkgs.nixlore.dev>
References: <65926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65926#issuecomment-519491491
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Care to explain what a tested binary is in this context?

Well first the log says
```
Error(s) when building project
```
And then
```
Unable to find executable: /build/source/build/build/bin/opj_compress
```
So to me it sounds like the `openjpg` binaries failed to compile and the tests failed because the binaries were not present.
