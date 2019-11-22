From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-machete: init at 2.12.1
Date: Fri, 22 Nov 2019 14:17:29 +0000
Message-ID: <73907.r321572387@nixpkgs.nixlore.dev>
In-Reply-To: <73907@nixpkgs.nixlore.dev>
References: <73907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73907#pullrequestreview-321572387
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This doesn't build for me because you're missing `pbr` in `nativeBuildInputs`
* https://github.com/VirtusLab/git-machete/blob/master/setup.py

Also, can we setup tests?
Those dependencies are at https://github.com/VirtusLab/git-machete/blob/master/test-requirements.txt, and belong in `checkInputs`. The test runner is `tox`.
