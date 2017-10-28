From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use patchelfUnstable in chromium/plugins.nix
Date: Sat, 28 Oct 2017 13:50:22 +0000
Message-ID: <29640.c340192281@nixpkgs.nixlore.dev>
In-Reply-To: <29640@nixpkgs.nixlore.dev>
References: <29640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29640#issuecomment-340192281
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next step would be to verify via strace, whether the segfault actually happens, when loading `libwidevinecdm.so`. If so, maybe our `ldd` has an issue similar to our `patchelf` in https://github.com/NixOS/nixpkgs/issues/22333

Does that sound plausible, @edolstra ?
