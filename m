From: "lapp0" <lapp0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty does not start more
Date: Fri, 18 Feb 2022 03:38:25 +0000
Message-ID: <80936.c1043829252@nixpkgs.nixlore.dev>
In-Reply-To: <80936@nixpkgs.nixlore.dev>
References: <80936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80936#issuecomment-1043829252
X-GitHub-Login: lapp0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`export LD_LIBRARY_PATH="/run/opengl-driver/lib:/run/opengl-driver-32/lib"` resulted in `vglrun -d :2 glxgears` rendering a black screen rather than an error, so it seems I have an issue that is likely unrelated now. Thanks so much for getting me past that hurdle!
