From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-jenkins: 1.3.0 -> 1.4.0
Date: Thu, 07 Feb 2019 01:03:26 +0000
Message-ID: <55340.c461250954@nixpkgs.nixlore.dev>
In-Reply-To: <55340@nixpkgs.nixlore.dev>
References: <55340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55340#issuecomment-461250954
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used the GitHub version (https://github.com/openstack/python-jenkins/) using `fetchgit` with `leaveDotGit = true` and it broke with an exception that such a tarball doesn't work for building and a PyPI tarball is recommended.
