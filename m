From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: make rust beta and nightly be build by hydra
Date: Wed, 11 Jan 2017 12:49:24 +0000
Message-ID: <21804.c271860233@nixpkgs.nixlore.dev>
In-Reply-To: <21804@nixpkgs.nixlore.dev>
References: <21804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21804#issuecomment-271860233
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin  From what i can tell at the https://github.com/NixOS/nixpkgs/pull/18101 discussion, i should probably add lowPrio to rustBeta and rustNightly, no?

That way we get hydra builds and the right priorities.
