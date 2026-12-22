From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] docker: 29.10.1 -> 29.10.2
Date: Tue, 22 Dec 2026 13:43:03 +0000
Message-ID: <605739.c7953182545@nixpkgs.nixlore.dev>
In-Reply-To: <605739@nixpkgs.nixlore.dev>
References: <605739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605739#issuecomment-7953182545
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 605739 --tests`
Commit: `2997f2fe9d827a259751268fd8a6a8594d0e2037`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- charliecloud.tests.charliecloud

  ✅ 2 tests built:

- docker.tests.docker (docker_29.tests.docker)
- tarsum.tests.dockerTools

  ✅ 18 packages built:

- docker-client
- docker (docker_29)
- docker-language-server
- docker-sbom
- copacetic
- docker-gc
- charliecloud
- devcontainer
- fn-cli
- gefyra
- docker-vackup
- airlift
- tarsum
- pipework
- python313Packages.jupyter-repo2docker
- wrkflw
- clickable
- python314Packages.jupyter-repo2docker
