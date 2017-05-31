From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia proprietary legacy driver 304 fails on nixos-rebuild
Date: Wed, 31 May 2017 12:34:59 +0000
Message-ID: <26250.c305175026@nixpkgs.nixlore.dev>
In-Reply-To: <26250@nixpkgs.nixlore.dev>
References: <26250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26250#issuecomment-305175026
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~We indeed don't setup `/run/opengl-driver-32` on i686 arch but why would it be needed if `/run/opengl-driver` contains 32-bit libraries?~~ (posted before your fix).
