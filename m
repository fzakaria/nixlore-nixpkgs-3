From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.99.1.1 -> 0.99.2
Date: Sat, 02 Mar 2019 22:37:18 +0000
Message-ID: <56590.c468967224@nixpkgs.nixlore.dev>
In-Reply-To: <56590@nixpkgs.nixlore.dev>
References: <56590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56590#issuecomment-468967224
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build matrix-synapse nixosTests.matrix-synapse

@pacien Thanks! BTW, you could consider adding yourself to ofborg so you could trigger this kind of builds yourself :) (the `matrix-synapse` one would be automatic, the `nixosTests.matrix-synapse` would have to be manual until ofborg is improved to take into account `passthru.tests` and we add the relevant line to the derivation) You can request addition to ofborg by opening a PR like https://github.com/NixOS/ofborg/pull/327
