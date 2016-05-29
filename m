From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wine-unstable: 1.9.7 -> 1.9.11; add optional dependencies; opencl-icd: init; refactor flags
Date: Sun, 29 May 2016 08:48:52 +0000
Message-ID: <15367.c222349736@nixpkgs.nixlore.dev>
In-Reply-To: <15367@nixpkgs.nixlore.dev>
References: <15367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15367#issuecomment-222349736
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I refactored wine's build expression to have a flag for everything, that's optional. Default flags are slightly less than in the original expression. I hope that this won't break any dependent, but it seems pretty reasonable, in that it includes widely used features like tls, curses, alsa, opengl and image formats.
