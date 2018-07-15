From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meson does not set rpath for non-pkg-config dependencies
Date: Sun, 15 Jul 2018 00:58:19 +0000
Message-ID: <43546.c405059768@nixpkgs.nixlore.dev>
In-Reply-To: <43546@nixpkgs.nixlore.dev>
References: <43546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43546#issuecomment-405059768
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fortunately, we have a hook that solves that for us by filling the rpath anyway.
