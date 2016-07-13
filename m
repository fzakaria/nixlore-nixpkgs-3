From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package for BitKeeper-7.3
Date: Wed, 13 Jul 2016 17:04:36 +0000
Message-ID: <16928.c232420512@nixpkgs.nixlore.dev>
In-Reply-To: <16928@nixpkgs.nixlore.dev>
References: <16928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16928#issuecomment-232420512
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wscott it's not paramount, but typically, each bump/addition is its own commit; so this PR would be a sequence of bumps of the dependencies, one commit per bump, and finally the addition of bitkeeper. There's no need to submit separate PRs if these changes are logically related, but if the bumps are unrelated they should be separate PRs (ideally).
