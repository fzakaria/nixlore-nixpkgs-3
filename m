From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM, test-driver: disable vmx cpu feature for guest vm
Date: Sat, 18 Apr 2020 04:41:51 +0000
Message-ID: <83920.c615557474@nixpkgs.nixlore.dev>
In-Reply-To: <83920@nixpkgs.nixlore.dev>
References: <83920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83920#issuecomment-615557474
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, my build required nested virtualization. `singularity-tools` uses a VM to build the container, so calling `nix build` was creating a guest within a guest.
