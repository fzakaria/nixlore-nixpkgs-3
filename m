From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: maintenance update and support RHEL 6 -like kernels
Date: Tue, 26 Dec 2017 13:52:55 +0000
Message-ID: <32954.c353971151@nixpkgs.nixlore.dev>
In-Reply-To: <32954@nixpkgs.nixlore.dev>
References: <32954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32954#issuecomment-353971151
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, that's what I've thought, the only fetcher available (one built into Nix) doesn't support `postFetch`. This can be fixed by relying on continuous deployment to create stable archives: https://docs.travis-ci.com/user/deployment

I don't think that Travis CI supports GitLab releases, but GitLab has its own CI: https://docs.gitlab.com/ce/ci/
