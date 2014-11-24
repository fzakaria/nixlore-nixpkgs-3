From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildEnv: Check the content of colliding paths.
Date: Mon, 24 Nov 2014 16:30:31 +0000
Message-ID: <5096.c64220463@nixpkgs.nixlore.dev>
In-Reply-To: <5096@nixpkgs.nixlore.dev>
References: <5096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5096#issuecomment-64220463
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: This one for example: https://headcounter.org/hydra/build/583003/nixlog/1/raw
But we could probably also avoid using `ignoreCollisions` for building the system path, firmware or `ghcWithPackages`.
