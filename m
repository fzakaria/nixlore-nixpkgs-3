From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixed fatal error with libX11 and libGL while building playonlinux
Date: Fri, 08 Mar 2019 16:15:10 +0000
Message-ID: <56997.c470984417@nixpkgs.nixlore.dev>
In-Reply-To: <56997@nixpkgs.nixlore.dev>
References: <56997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56997#issuecomment-470984417
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I actually think you should get the drivers from `/run/opengl-driver/lib` instead of adding `libGL`
