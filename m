From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meson produces incorrect rpath for local libraries
Date: Sun, 31 Dec 2017 08:10:58 +0000
Message-ID: <31222.c354591163@nixpkgs.nixlore.dev>
In-Reply-To: <31222@nixpkgs.nixlore.dev>
References: <31222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31222#issuecomment-354591163
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, the epiphany no longer finds `libephysync.so`, even though we are patching the rpath and according to `patchelf --print-rpath` it contains `/nix/store/…-epiphany-3.26.4/lib/epiphany`.
