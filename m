From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11_beta: reinit at 410.57
Date: Sun, 14 Oct 2018 19:29:11 +0000
Message-ID: <45030.c429654869@nixpkgs.nixlore.dev>
In-Reply-To: <45030@nixpkgs.nixlore.dev>
References: <45030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45030#issuecomment-429654869
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> other then hardware.opengl.driSupport32Bit = true; in your configuration.nix, there is nothing special required for 32bit libs.

Oh, that was it indeed, enabling that makes steam work. But it's a bit odd to now require this setting, because steam worked without it before.

Anyways, other than the minor things I mentioned above, this PR looks good to me. The only other thing is to fixup the commits a bit by squashing/renaming.
