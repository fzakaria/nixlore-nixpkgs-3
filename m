From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `kitty` complains about missing EGL under Wayland
Date: Mon, 13 May 2019 21:04:27 +0000
Message-ID: <61470.c491986251@nixpkgs.nixlore.dev>
In-Reply-To: <61470@nixpkgs.nixlore.dev>
References: <61470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61470#issuecomment-491986251
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like Wayland support in GLFW is experimental, and not currently enabled in nixpkgs. I'll experiment with this a bit.
