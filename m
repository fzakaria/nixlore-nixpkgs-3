From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.0.0 -> 1.1.0
Date: Sun, 07 Jul 2019 12:38:49 +0000
Message-ID: <64381.c508996509@nixpkgs.nixlore.dev>
In-Reply-To: <64381@nixpkgs.nixlore.dev>
References: <64381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64381#issuecomment-508996509
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test failure looks like a spurious timeout of the postgresql unit, let's attempt it again.

@grahamcofborg build nixosTests.matrix-synapse
