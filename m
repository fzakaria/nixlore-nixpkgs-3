From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitAndTools.git-remote-hg: 0.2 -> 1.0.0
Date: Thu, 11 Apr 2019 22:02:56 +0000
Message-ID: <59332.r225815263@nixpkgs.nixlore.dev>
In-Reply-To: <59332@nixpkgs.nixlore.dev>
References: <59332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59332#pullrequestreview-225815263
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

See above minor comments.

This appears to be a python application https://github.com/mnauw/git-remote-hg/blob/master/setup.py.
So we should be using `buildPythonApplication` and fetching with `fetchPypi`.
##### https://pypi.org/project/git-remote-hg/

You should also document the upstream source changes in the commit msg.
