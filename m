From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [RFC] hostbridge and IPv6 for containers
Date: Wed, 16 Mar 2016 20:11:26 +0000
Message-ID: <12736.c197525659@nixpkgs.nixlore.dev>
In-Reply-To: <12736@nixpkgs.nixlore.dev>
References: <12736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12736#issuecomment-197525659
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you maybe group your commits into 2 or 3 commits without the fixes?

Will do. Also there is one little detail missing: when host-bridge is used, the vb-\* device needs to be deleted to make sure. Got bitten by this unclean exit several times now…

How do I go then with this PR? Surely it shouldn't be merged into 15.09 anymore. But is it for master or can it also go into 16.x?
