From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libinput binaries are non-functional (missing python/evdev?)
Date: Wed, 08 Jul 2020 13:42:11 +0000
Message-ID: <48252.c655528132@nixpkgs.nixlore.dev>
In-Reply-To: <48252@nixpkgs.nixlore.dev>
References: <48252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48252#issuecomment-655528132
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue was actually fixed by the original pull request, not sure why GitHub did not close it.

However, due to confluence of two later changes, it regressed. I opened https://github.com/NixOS/nixpkgs/pull/92715, however, it bloats libinput maybe too much.
