From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No in-build execution for CMake managed builds
Date: Tue, 20 Sep 2022 20:03:52 +0000
Message-ID: <22060.c1252845921@nixpkgs.nixlore.dev>
In-Reply-To: <22060@nixpkgs.nixlore.dev>
References: <22060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22060#issuecomment-1252845921
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What actually is the root cause of the `# RPATH of binary ... contains a forbidden reference to /build/` error? I can't seem to find any examples where that has been fixed without setting `-DCMAKE_SKIP_BUILD_RPATH=ON`.
