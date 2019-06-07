From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python package build input executables not in PATH in development mode shell
Date: Fri, 07 Jun 2019 16:20:44 +0000
Message-ID: <59257.c499948994@nixpkgs.nixlore.dev>
In-Reply-To: <59257@nixpkgs.nixlore.dev>
References: <59257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59257#issuecomment-499948994
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `depsBuildBuild` instead of `nativeBuildInputs` fixed that issue for me.
