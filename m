From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] skopeo: 0.1.18 -> 0.1.22
Date: Wed, 28 Jun 2017 19:23:22 +0000
Message-ID: <26935.c311761590@nixpkgs.nixlore.dev>
In-Reply-To: <26935@nixpkgs.nixlore.dev>
References: <26935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26935#issuecomment-311761590
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out the directory /etc/docker is created at the first start of docker daemon.
But the directory /etc/docker/certs.d is not.
It seems to be a well-known docker related directory https://docs.docker.com/engine/security/certificates/.
