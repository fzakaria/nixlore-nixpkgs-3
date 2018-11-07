From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: prepare for python3 switch
Date: Wed, 07 Nov 2018 07:32:37 +0000
Message-ID: <49858.c436530694@nixpkgs.nixlore.dev>
In-Reply-To: <49858@nixpkgs.nixlore.dev>
References: <49858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49858#issuecomment-436530694
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since affinity is no longer a dependency of synapse, I think it should just be removed outright; it has not been updated for more than a decade and does not appear to be referenced by any other expression.
