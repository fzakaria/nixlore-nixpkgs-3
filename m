From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.99.4 -> 0.99.5
Date: Wed, 22 May 2019 17:39:26 +0000
Message-ID: <61899.c494899094@nixpkgs.nixlore.dev>
In-Reply-To: <61899@nixpkgs.nixlore.dev>
References: <61899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61899#issuecomment-494899094
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mguentner Do you have ofborg access? if not, I think you should ask for it with a PR like https://github.com/NixOS/ofborg/pull/361 ; which will allow you to add a line like `@ofborg build nixosTests.matrix-synapse` in your PR text, making @ofborg build the test on more infrastructures than you likely can test locally :)

@ofborg build nixosTests.matrix-synapse
