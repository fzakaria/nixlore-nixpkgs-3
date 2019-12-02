From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3d does not build
Date: Mon, 02 Dec 2019 19:15:13 +0000
Message-ID: <74809.c560539455@nixpkgs.nixlore.dev>
In-Reply-To: <74809@nixpkgs.nixlore.dev>
References: <74809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74809#issuecomment-560539455
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error message smells similar than https://github.com/K-3D/k3d/issues/34.

Shouldn't the current release include https://github.com/K-3D/k3d/commit/1f00da7941bf2d8b21a89e1691bbc493abd41dca ? If so, why do we still build with imagemagick?
