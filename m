From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devilutionx: unstable-2019-07-28 -> 0.5.0
Date: Sat, 19 Oct 2019 06:52:11 +0000
Message-ID: <70971.c544108381@nixpkgs.nixlore.dev>
In-Reply-To: <70971@nixpkgs.nixlore.dev>
References: <70971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70971#issuecomment-544108381
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jsamsa's suggestion looks correct. The output as listed in your comment is `devilutionx.app`, which is a folder structure that contains the executable (among other things). The whole `devilutionx.app` is the GUI app and should be moved into `$out/Applications` as already recommended. I don't see anything in that output that obviously needs to be moved elsewhere either.
