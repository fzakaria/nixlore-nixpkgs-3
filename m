From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] docker: 29.10.1 -> 29.10.2
Date: Tue, 22 Dec 2026 14:06:06 +0000
Message-ID: <605740.c7953924905@nixpkgs.nixlore.dev>
In-Reply-To: <605740@nixpkgs.nixlore.dev>
References: <605740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605740#issuecomment-7953924905
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 605740 --tests`
Commit: `db39cc37b50d531f171a47666636432214178240`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- charliecloud.tests.charliecloud

  ✅ 3 tests built:

- colima.tests.version
- docker.tests.docker (docker_29.tests.docker)
- tarsum.tests.dockerTools

  ✅ 19 packages built:

- copacetic
- docker (docker_29)
- docker-client
- charliecloud
- docker-language-server
- airlift
- docker-gc
- docker-sbom
- docker-vackup
- fn-cli
- gefyra
- clickable
- pipework
- python313Packages.jupyter-repo2docker
- tarsum
- python314Packages.jupyter-repo2docker
- wrkflw
- devcontainer
- colima
