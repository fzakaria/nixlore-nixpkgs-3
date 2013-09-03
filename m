From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-lint: add check for meta.platforms attribute
Date: Tue, 03 Sep 2013 11:57:50 +0000
Message-ID: <904.c23707195@nixpkgs.nixlore.dev>
In-Reply-To: <904@nixpkgs.nixlore.dev>
References: <904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/904#issuecomment-23707195
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say this is a good step forward: define supported platforms on all packages and when we want to explicitly disable hydra builds, do something like `meta.skipHydra = true;`
