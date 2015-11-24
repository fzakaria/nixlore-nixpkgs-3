From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix method for dynamic resource allocation (CPU cores, PCI devices)?
Date: Tue, 24 Nov 2015 11:50:03 +0000
Message-ID: <11217.c159242770@nixpkgs.nixlore.dev>
In-Reply-To: <11217@nixpkgs.nixlore.dev>
References: <11217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11217#issuecomment-159242770
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Potentially if Nix can configure containers with resource limits. But again it's a fixed static build-time configuration, not something that is meant to be bootstrapped and teared down at runtime depending on the system's needs.
