From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix typos in docker tools docs
Date: Wed, 30 Jan 2019 16:37:56 +0000
Message-ID: <54951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54951
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`docker list images` doesn't seem to exist while `docker image list` works for me but does not show up in the docker docs nor in `docker image --help`.
I found [`docker images`](https://docs.docker.com/engine/reference/commandline/images/) and [`docker image ls`](https://docs.docker.com/engine/reference/commandline/image_ls/) which look the same, with the former showing more documentation, so I picked that one.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54951
base-commit: 5b622c115d132772dc9739d35561e184d3375a5d
