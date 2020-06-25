From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Group packages by language/builder via dummy maintainer
Date: Thu, 25 Jun 2020 14:58:18 +0000
Message-ID: <89017.c649602721@nixpkgs.nixlore.dev>
In-Reply-To: <89017@nixpkgs.nixlore.dev>
References: <89017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89017#issuecomment-649602721
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like the approach in #84177 is the preferred one?

No, this is works differently. Currently a team is just a pointer to a list of people and not an entity in itself so it isn't useful for repology.

> I'd be happy to be part of a Go maintainer team.

I made a team for Golang compliers in https://github.com/NixOS/nixpkgs/pull/90225, feel free to open a PR to add yourself.
