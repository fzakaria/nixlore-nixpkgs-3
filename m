From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: debootstrap: setup fail with jessie (systemd related)
Date: Tue, 26 May 2015 07:57:46 +0000
Message-ID: <8000.c105433410@nixpkgs.nixlore.dev>
In-Reply-To: <8000@nixpkgs.nixlore.dev>
References: <8000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8000#issuecomment-105433410
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has already been patched upstream: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=776912
And I can confirm, that a debootstrap update resolves this: https://github.com/NixOS/nixpkgs/pull/8001
