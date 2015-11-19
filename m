From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: apply wrapper to all packages in python.buildEnv extraLibs
Date: Thu, 19 Nov 2015 12:47:38 +0000
Message-ID: <11147.c158047286@nixpkgs.nixlore.dev>
In-Reply-To: <11147@nixpkgs.nixlore.dev>
References: <11147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11147#issuecomment-158047286
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, that's painful (we have to put it back there, it's because the step is also called postBuild)
