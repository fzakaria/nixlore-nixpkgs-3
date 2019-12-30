From: "purefn" <purefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_when_building_a_layered_docker_image,_ignore_it?= =?utf-8?q?_if_tar_encounters_cha=E2=80=A6?=
Date: Mon, 30 Dec 2019 21:51:31 +0000
Message-ID: <75911.c569806643@nixpkgs.nixlore.dev>
In-Reply-To: <75911@nixpkgs.nixlore.dev>
References: <75911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75911#issuecomment-569806643
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo Changed the final image tar to ignore the file changes it detected, added comments, and reformatted git commit as per @jonringer's suggestion. Should be good to merge now. Let me know if there is anything else.
