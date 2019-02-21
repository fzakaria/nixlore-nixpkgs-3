From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.clay has missing dependencies
Date: Thu, 21 Feb 2019 11:22:16 +0000
Message-ID: <54958.c465963600@nixpkgs.nixlore.dev>
In-Reply-To: <54958@nixpkgs.nixlore.dev>
References: <54958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54958#issuecomment-465963600
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that upstream does not support recent versions of these packages. `hspec`, for example, is currently at version "2.6.1". Upstream should publish a new version of `clay` that remedies these issues, then it will compile successfully in Nixpkgs.
