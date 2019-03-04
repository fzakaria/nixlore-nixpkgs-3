From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qgis: 2.18.28 -> 3.4.5
Date: Mon, 04 Mar 2019 13:41:35 +0000
Message-ID: <56486.c469256563@nixpkgs.nixlore.dev>
In-Reply-To: <56486@nixpkgs.nixlore.dev>
References: <56486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56486#issuecomment-469256563
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the build jobs are failing because of timeout, but this is not unexpected given the time required to build QGis.

On aarch64-linux, the failure is related to qtwebkit, so unrelated to this PR.
