From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dotnet-stage0-sdk (`aarch64-linux`)
Date: Sat, 19 Dec 2026 01:19:00 +0000
Message-ID: <603842.c7858224888@nixpkgs.nixlore.dev>
In-Reply-To: <603842@nixpkgs.nixlore.dev>
References: <603842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603842#issuecomment-7858224888
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building this on qemu, but it's extremely slow.  If anyone has a native aarch64 machine, it would be nice to try what @JamieMagee suggested:

> failing the build if the SDK tarball is missing

And using `--keep-failed` to investigate a bit.
