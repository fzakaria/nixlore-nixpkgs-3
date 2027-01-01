From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: Add --disable-pie if isStatic && isAarch64
Date: Fri, 01 Jan 2027 06:41:02 +0000
Message-ID: <500039.c8275078086@nixpkgs.nixlore.dev>
In-Reply-To: <500039@nixpkgs.nixlore.dev>
References: <500039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500039#issuecomment-8275078086
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not yet, I had an idea: Make a runtime test with the meson emulator thingy.

(The emulator is already required because of glibc, so this does not increase the build-time closure size.)
