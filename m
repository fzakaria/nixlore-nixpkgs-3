From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: documentation: General advice on handling package name conflicts
Date: Wed, 30 Dec 2026 03:22:21 +0000
Message-ID: <443984.c8208518549@nixpkgs.nixlore.dev>
In-Reply-To: <443984@nixpkgs.nixlore.dev>
References: <443984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443984#issuecomment-8208518549
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's always the disgustingly verbose way that go handles it: (host-owner-repo)

If we omitted host and put the repo first, that'd be e.g. `lux_iawia002` and `lux_lumen-oss`
Not particularly descriptive names, but at least they're differentiable.


What do other distros do, by the way?
