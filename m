From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfn-lint: propagate setuptools
Date: Sat, 09 Nov 2019 17:55:47 +0000
Message-ID: <73065.c552122490@nixpkgs.nixlore.dev>
In-Reply-To: <73065@nixpkgs.nixlore.dev>
References: <73065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73065#issuecomment-552122490
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For PRs which cause more than ~100 rebuilds they should be made against staging so that people on master don't have to wind up in a situation where they need to rebuild a lot of packages just to do their dev.

https://nixos.org/nixpkgs/manual/#submitting-changes-staging-branch
