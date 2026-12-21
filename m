From: "NoobInTheNet" <NoobInTheNet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgbackrest: 2.58.0 -> 2.60.2
Date: Mon, 21 Dec 2026 16:23:28 +0000
Message-ID: <589381.c7918916107@nixpkgs.nixlore.dev>
In-Reply-To: <589381@nixpkgs.nixlore.dev>
References: <589381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589381#issuecomment-7918916107
X-GitHub-Login: NoobInTheNet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221162328.khDVca9DhDvb2d8BCgX0gC55hLWjLJdQcV3nS1YKNt4@z>

Hi @tcoenraad and @zaninime 😄

[pgBackRest 2.60.2](https://github.com/pgbackrest/pgbackrest/releases/tag/release/2.60.2) came out today with the fix from pgbackrest/pgbackrest#2927. When I [tested the fix upstream](https://github.com/pgbackrest/pgbackrest/pull/2927#issuecomment-7313744586), `repo1` got all 12 WAL segments while `repo2` was down, even with a batch size of `1MiB`.

@tcoenraad, would it make sense to bump this PR to 2.60.2 now? I'm still happy to test it on `x86_64-linux`, `aarch64-linux` and `aarch64-darwin`.
