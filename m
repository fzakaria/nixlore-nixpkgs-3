From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL.so missing in the mesa-drivers package
Date: Sun, 06 May 2018 12:33:46 +0000
Message-ID: <40001.c386876263@nixpkgs.nixlore.dev>
In-Reply-To: <40001@nixpkgs.nixlore.dev>
References: <40001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40001#issuecomment-386876263
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unsure what's the rationale behind not handling `libGL.so` the same way it is done with `libGLU.so`: https://github.com/NixOS/nixpkgs/blob/67ef59fd26c78fc34811c846f770ee855b2f0d0f/pkgs/top-level/python-packages.nix#L11572-L11573 but if we do, as mentioned above, it seems to work for me.
