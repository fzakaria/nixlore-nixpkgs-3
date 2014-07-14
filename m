From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update the Haskell lens library to 4.3
Date: Mon, 14 Jul 2014 23:48:36 +0000
Message-ID: <3273.c48974588@nixpkgs.nixlore.dev>
In-Reply-To: <3273@nixpkgs.nixlore.dev>
References: <3273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3273#issuecomment-48974588
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like doCheck = false is set to me? But however, it seems someone else updated this already :)

EDIT: Ahh it's true in master. It turns out the bug was not in lens but in a library it depended on, which fixed this upstream. The hackage updates brought in must have included the new dependency.
