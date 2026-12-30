From: "alejandro-angulo" <alejandro-angulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.python-roborock: 7.26.1 -> 7.41.0
Date: Wed, 30 Dec 2026 20:25:07 +0000
Message-ID: <608326.c8233621218@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326#issuecomment-8233621218
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230202507.qWFjtyB7fp4eNzeP6SJRqcj_yw632fGEl-GSJTy_fYU@z>

@dotlambda I updated the PR to drop the patch on the snapshots and instead removed the `pythonRelaxDeps` list. I took a look at the home assistant project in this repo and noticed there was an earlier PR to perform this update (I missed this earlier :grimacing: ) https://github.com/NixOS/nixpkgs/pull/603555 . Unsure if I should close this PR and we instead get the existing PR updated or if I should leave this one open.

@Allsimon thanks for getting that PR merged upstream :tada:
