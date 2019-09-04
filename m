From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: Refactor to generic builder
Date: Wed, 04 Sep 2019 15:32:32 +0000
Message-ID: <35381.c527955261@nixpkgs.nixlore.dev>
In-Reply-To: <35381@nixpkgs.nixlore.dev>
References: <35381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35381#issuecomment-527955261
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to revisit this.

When https://github.com/NixOS/nixpkgs/pull/68101 is merged we'll have _4_ versions of Go in nixpkgs that only differ slightly.
This makes reviewing version bumps harder than it has to be.
