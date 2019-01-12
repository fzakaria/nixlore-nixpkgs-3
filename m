From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_rpi: allow modDirVersion override
Date: Sat, 12 Jan 2019 01:48:47 +0000
Message-ID: <53821.c453709235@nixpkgs.nixlore.dev>
In-Reply-To: <53821@nixpkgs.nixlore.dev>
References: <53821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53821#issuecomment-453709235
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try using `overrideAttrs` instead, which IIRC should handle this out of the box? Docs: https://nixos.org/nixpkgs/manual/#sec-pkg-overrideAttrs
