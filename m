From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ats-pkg init at 3.2.1.8
Date: Sat, 23 Mar 2019 10:20:14 +0000
Message-ID: <44887.c475857989@nixpkgs.nixlore.dev>
In-Reply-To: <44887@nixpkgs.nixlore.dev>
References: <44887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44887#issuecomment-475857989
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now see the error in my ways - the supposedly erroneous version above was coming from `haskellPackages.ats-pkg`, which appears to be the canonical way of dealing with hackage packages in nix. And it works, so closing this.
