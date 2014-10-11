From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino-core: bump version from 1.0.2 to 1.0.6
Date: Sat, 11 Oct 2014 20:59:05 +0000
Message-ID: <4449.c58764325@nixpkgs.nixlore.dev>
In-Reply-To: <4449@nixpkgs.nixlore.dev>
References: <4449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4449#issuecomment-58764325
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why don't you use a tarball from https://github.com/arduino/Arduino/releases combined with `fetchGithub`? It solves the size problem.
