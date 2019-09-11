From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/podman: support configuring registries and policy [WIP]
Date: Wed, 11 Sep 2019 15:57:44 +0000
Message-ID: <68343.c530446474@nixpkgs.nixlore.dev>
In-Reply-To: <68343@nixpkgs.nixlore.dev>
References: <68343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68343#issuecomment-530446474
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That PR uses raw text for the config - here we take an attrset and turn that into JSON. podman does work here for my basic use cases. The only real thing pending that I'm aware of is proper rootless supports but we to wait for various component updates for that.
