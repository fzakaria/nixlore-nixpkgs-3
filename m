From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: use ssh-keysign from PATH
Date: Sun, 28 Jul 2019 10:38:30 +0000
Message-ID: <63585.c515751608@nixpkgs.nixlore.dev>
In-Reply-To: <63585@nixpkgs.nixlore.dev>
References: <63585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63585#issuecomment-515751608
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can use `IgnoreUnknown Foo`, and then non-patched versions will just ignore it. (Not that I think it’s a good idea.)

Okay, so I guess that's an option. There doesn't seem to be a sensible distro-independent default, anyhow. It lives at `/usr/lib/openssh/ssh-keysign` on Debian, `/usr/lib/ssh/ssh-keysign` on Arch, `/usr/libexec/openssh/ssh-keysign` on Fedora, etc.
