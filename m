From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixed fatal error with libX11 and libGL while building playonlinux
Date: Fri, 08 Mar 2019 18:45:26 +0000
Message-ID: <56997.c471033560@nixpkgs.nixlore.dev>
In-Reply-To: <56997@nixpkgs.nixlore.dev>
References: <56997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56997#issuecomment-471033560
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I mean, you should wrap the package definition with /run/opengl-driver/lib instead of adding it to the library paths. The fix for the build is still needed, it doesn't work on master
