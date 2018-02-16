From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macOS/darwin 'dyld: Library not loaded' for dependency - meson issue with pkgconfig and rpath
Date: Fri, 16 Feb 2018 16:41:01 +0000
Message-ID: <34545.c366288751@nixpkgs.nixlore.dev>
In-Reply-To: <34545@nixpkgs.nixlore.dev>
References: <34545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34545#issuecomment-366288751
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out this is an issue with Meson.
Filed there and closing here: https://github.com/mesonbuild/meson/issues/3077
