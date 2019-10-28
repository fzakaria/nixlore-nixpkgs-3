From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stop using hardeningDisable = [ "fortify" ]; for Go packages
Date: Mon, 28 Oct 2019 13:12:47 +0000
Message-ID: <72093.c546939123@nixpkgs.nixlore.dev>
In-Reply-To: <72093@nixpkgs.nixlore.dev>
References: <72093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72093#issuecomment-546939123
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only one package fails in `nox-review` (`python3Packages.jupyter-repo2docker`). This one is already broken on master.
cc maintainer @costrouc
