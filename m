From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.33.6 -> 0.33.8
Date: Fri, 02 Nov 2018 17:34:29 +0000
Message-ID: <49604.c435454167@nixpkgs.nixlore.dev>
In-Reply-To: <49604@nixpkgs.nixlore.dev>
References: <49604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49604#issuecomment-435454167
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK thanks! I did most of my dependency-checking by grepping for the package names in the source, didn't notice the reference to `affinity` was in `CHANGES.md` :)

I've pushed updated packages to both this PR and the 18.09 backport.

@GrahamcOfBorg test matrix-synapse
