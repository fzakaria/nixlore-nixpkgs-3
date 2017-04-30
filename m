From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-play-music-desktop-player: init at 4.2.0
Date: Sun, 30 Apr 2017 16:46:15 +0000
Message-ID: <22554.c298242978@nixpkgs.nixlore.dev>
In-Reply-To: <22554@nixpkgs.nixlore.dev>
References: <22554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22554#issuecomment-298242978
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, testing on `i686-linux` is easy: `pkgsi686Linux.hello` will build `i686-linux` version of `hello` on `x86_64-linux` host. You may need to make sure that `/run/opengl-driver-32` symlink is enabled.
