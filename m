From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot override options with type of `attrs`
Date: Tue, 19 Sep 2023 17:52:19 +0000
Message-ID: <85508.c1726225699@nixpkgs.nixlore.dev>
In-Reply-To: <85508@nixpkgs.nixlore.dev>
References: <85508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85508#issuecomment-1726225699
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately types are kind of hard to properly deprecate, see the reverted https://github.com/NixOS/nixpkgs/pull/99132 and https://github.com/NixOS/nixpkgs/pull/248278.

I don't have the time to work on this really though, so I'd appreciate others going for it instead.
