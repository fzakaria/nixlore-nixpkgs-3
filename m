From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] safe-money: Fix dependencies for safe-money-*
Date: Mon, 10 Sep 2018 11:45:46 +0000
Message-ID: <46479.c419884765@nixpkgs.nixlore.dev>
In-Reply-To: <46479@nixpkgs.nixlore.dev>
References: <46479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46479#issuecomment-419884765
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build haskellPackages.safe-money-aeson haskellPackages.safe-money-store haskellPackages.safe-money-cereal haskellPackages.safe-money-serialise haskellPackages.safe-money-xmlbf
