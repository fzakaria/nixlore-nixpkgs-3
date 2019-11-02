From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Invidious: init
Date: Sat, 02 Nov 2019 14:38:29 +0000
Message-ID: <67664.c549049445@nixpkgs.nixlore.dev>
In-Reply-To: <67664@nixpkgs.nixlore.dev>
References: <67664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67664#issuecomment-549049445
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I didn't update my comment: Initially I thought about `allowDatabaseFromOutside` but then I thought that just `password != null` is a simpler version of that. Though I guess `allowDatabaseFromOutside` could also open the postgres port in the firewall, and it's also easier to discover when you need it. Yeah maybe the mockup above plus that option is the way to go.

`munge` sounds interesting, though I'd rather not tie this module to it :)
