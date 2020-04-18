From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs/brlaser: upgrade to v6
Date: Sat, 18 Apr 2020 18:24:11 +0000
Message-ID: <79246.c615920595@nixpkgs.nixlore.dev>
In-Reply-To: <79246@nixpkgs.nixlore.dev>
References: <79246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79246#issuecomment-615920595
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, despite the "major version" upgrade the changelog appears to imply just adding new features, and it has no reverse dependencies, so :+1: 

EDIT: Didn't notice this initially, but for future reference the commit subject and PR title should be:

> brlaser: 5 -> 6

Per guidelines on https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md
