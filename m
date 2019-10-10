From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioinflux: init at 0.9.0
Date: Thu, 10 Oct 2019 23:46:43 +0000
Message-ID: <70840.c540843152@nixpkgs.nixlore.dev>
In-Reply-To: <70840@nixpkgs.nixlore.dev>
References: <70840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70840#issuecomment-540843152
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I honestly don't know either, but nixos tests allow for you to have many vm's on a virtual network, so they should in theory be able to do cross computer network communication. However, this is probably overkill for just the package, as it would also require nixos modules to configure the VMs initially.

For python packages, you will want to just run the unit tests, this should give a good indication that the package is valid with it's dependencies, without requiring too much setup or compute.
