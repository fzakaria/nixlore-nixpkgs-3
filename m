From: "sorokin" <sorokin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kernel and openssh update for release-16.03
Date: Sat, 12 Nov 2016 10:54:43 +0000
Message-ID: <20359.c260115179@nixpkgs.nixlore.dev>
In-Reply-To: <20359@nixpkgs.nixlore.dev>
References: <20359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20359#issuecomment-260115179
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failed, I'm not sure it is caused by my changes.

The failed package is autobuild, it was rebuilt because it depends on openssh. But it fails to build with the same error message without my changes too.
