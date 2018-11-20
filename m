From: "MMesch" <MMesch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Integration of kernels and extensions with jupyter
Date: Tue, 20 Nov 2018 15:26:21 +0000
Message-ID: <49807.c440312743@nixpkgs.nixlore.dev>
In-Reply-To: <49807@nixpkgs.nixlore.dev>
References: <49807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49807#issuecomment-440312743
X-GitHub-Login: MMesch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you experienced with node2nix and would it support such a capability?

I am not experienced with it but I am going to investigate it more. In particular [this](https://github.com/svanderburg/node2nix#deploying-a-collection-of-npm-packages-from-the-npm-registry) functionality. would be nice to have a continuous thread where we can exchange on this. It seems that we have the same goal.

There is another command that I want to bring up: `jupyter labextension link` (instead of `install`) links in a jupyterlab extension from another folder. I am not sure if that replaces the staging folder. Maybe this could help to link together extensions from different nix derivations and then build jupyterlab in another folder from them?
