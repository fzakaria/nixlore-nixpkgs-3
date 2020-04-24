From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra fails to build due to broken darcs
Date: Fri, 24 Apr 2020 17:51:47 +0000
Message-ID: <85936.c619159075@nixpkgs.nixlore.dev>
In-Reply-To: <85936@nixpkgs.nixlore.dev>
References: <85936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85936#issuecomment-619159075
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that Darcs is fixed in master for GHC 8.8.3 but not yet released - you can either use older GHC for it (GHC 8.6.5 should work) or disable darcs as a dependency for hydra.
