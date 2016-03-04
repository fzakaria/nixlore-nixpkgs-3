From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] java program: Init.
Date: Fri, 04 Mar 2016 10:16:51 +0000
Message-ID: <13661.c192220875@nixpkgs.nixlore.dev>
In-Reply-To: <13661@nixpkgs.nixlore.dev>
References: <13661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13661#issuecomment-192220875
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that this is better since it avoids an unnecessary search through systemPackages. Typically you would use `nix-shell -p jdk` and then the setup-hook gets run so I don't see any need to modify any packages since that is probably a more common use case. But someone else might have other opinions on this.
