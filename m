From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hydra: 2018-08-07 -> 2019-02-01
Date: Tue, 05 Feb 2019 09:15:53 +0000
Message-ID: <55101.r199971336@nixpkgs.nixlore.dev>
In-Reply-To: <55101@nixpkgs.nixlore.dev>
References: <55101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55101#pullrequestreview-199971336
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I would prefer to create two separated tests, one with Nix stable and one with Nix unstable instead of having to boot two VMs at the same time. In case of failure, it will also be easier to know which version of Nix failed.
