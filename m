From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages: automatic regeneration is hard to audit
Date: Mon, 03 Jun 2019 19:21:44 +0000
Message-ID: <62243.c498391064@nixpkgs.nixlore.dev>
In-Reply-To: <62243@nixpkgs.nixlore.dev>
References: <62243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62243#issuecomment-498391064
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, https://github.com/NixOS/nixpkgs/commit/24e623f3f131c99854d6efab8508a14f799f3d66 did broke `nodePackages.tedicross` (due to a broken tarball of one of its dependencies, see https://github.com/NixOS/nixpkgs/issues/62632). This hasn't been detected before merging.
