From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.0.0 -> 1.1.0
Date: Mon, 08 Jul 2019 14:46:55 +0000
Message-ID: <64381.c509256288@nixpkgs.nixlore.dev>
In-Reply-To: <64381@nixpkgs.nixlore.dev>
References: <64381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64381#issuecomment-509256288
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's see if it's postgresql that's broken, if not then it's most likely a bug in this PR for some reason I can't think of right now, potentially with some postgresql activation script or similar.

@GrahamcOfBorg build nixosTests.postgresql
