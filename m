From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Wed, 15 May 2019 21:34:22 +0000
Message-ID: <56265.c492832244@nixpkgs.nixlore.dev>
In-Reply-To: <56265@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#issuecomment-492832244
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although on a related issue, I'll argue that in many cases, we don't actually need a `dataDir` option and removing that flexibility wouldn't hurt anybody and would only simplify the services (and make them less buggy too probably, because who knows whether anybody tested with a different `dataDir`).
