From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] jupyter editor including extensions
Date: Wed, 21 Nov 2018 18:07:25 +0000
Message-ID: <50858.c440760713@nixpkgs.nixlore.dev>
In-Reply-To: <50858@nixpkgs.nixlore.dev>
References: <50858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50858#issuecomment-440760713
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a semi working implementation of this. I got `@jupyterlab/toc` to add but some other extensions are not as trivial. I will be closing this issue to create a much cleaner one with it working properly. Should see a PR in about a week. I will CC you. I will also be closing this along with two other PRs to combine with this one. https://github.com/NixOS/nixpkgs/pull/49807,  https://github.com/NixOS/nixpkgs/pull/49721, and https://github.com/NixOS/nixpkgs/pull/50858.

This will lead to a PR with better python 3 support for jupyter (newest releases are python 3.5+ only). Addition of 3 kernels (c, go, ansible) and 20 jupyterlab extensions. Also will have an editor that has a clean way to add kernels and extensions. This will be a big PR but I am finding that they all depend on each other.
