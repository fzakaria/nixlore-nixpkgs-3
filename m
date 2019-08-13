From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] intake: 0.4.4 -> 0.5.3
Date: Tue, 13 Aug 2019 00:42:12 +0000
Message-ID: <66412.c520645797@nixpkgs.nixlore.dev>
In-Reply-To: <66412@nixpkgs.nixlore.dev>
References: <66412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66412#issuecomment-520645797
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python37Packages.optuna`  might not depend on intake, so it doesn't get grabbed in the `nix-review`. 

Either way, annoying that so much has broken from a minor bump on numpy.
