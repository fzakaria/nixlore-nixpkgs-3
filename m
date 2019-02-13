From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x11docker: init at 5.4.1
Date: Wed, 13 Feb 2019 19:44:16 +0000
Message-ID: <55723.c463340132@nixpkgs.nixlore.dev>
In-Reply-To: <55723@nixpkgs.nixlore.dev>
References: <55723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55723#issuecomment-463340132
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just nuking nxproxy would break x2goclient. Ideally we could get multiple outputs from this build, similar to https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/nx
