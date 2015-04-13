From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildEnv: Check the content of colliding paths.
Date: Mon, 13 Apr 2015 11:10:38 +0000
Message-ID: <5096.c92315606@nixpkgs.nixlore.dev>
In-Reply-To: <5096@nixpkgs.nixlore.dev>
References: <5096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5096#issuecomment-92315606
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: One thing that comes immediately into my mind would be reducing the noise [while building the `system-path`](https://headcounter.org/hydra/build/645075/nixlog/1/raw). And `ghcWithPackages` as @7c6f434c pointed out already.
