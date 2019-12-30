From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_when_building_a_layered_docker_image,_ignore_it?= =?utf-8?q?_if_tar_encounters_cha=E2=80=A6?=
Date: Mon, 30 Dec 2019 21:38:13 +0000
Message-ID: <75911.c569803855@nixpkgs.nixlore.dev>
In-Reply-To: <75911@nixpkgs.nixlore.dev>
References: <75911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75911#issuecomment-569803855
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Reformat it how? It's formatted according to the CONTRIBUTING.md unless there is a detail I'm missing.

Since dockerTools refers to an attr set, I'm assuming something like:
```
dockerTools.buildLayeredImage: fix building images in parallel
```
