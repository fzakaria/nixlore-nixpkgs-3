From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 16.50 -> 16.60
Date: Tue, 07 Feb 2017 20:14:31 +0000
Message-ID: <22241.c278126207@nixpkgs.nixlore.dev>
In-Reply-To: <22241@nixpkgs.nixlore.dev>
References: <22241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22241#issuecomment-278126207
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@plchldr You should be able to take the old default.nix and `callPackage` it from your `packageOverrides`, or revert the 16.60 change in git and rebase on unstable if you already have a git repo for your nixpkgs.

Did you try last version I posted with linux 4.9?  Maybe we can still get it working.
