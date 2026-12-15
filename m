From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet-sdk: add withWorkloads support
Date: Tue, 15 Dec 2026 01:07:27 +0000
Message-ID: <498033.c7719533090@nixpkgs.nixlore.dev>
In-Reply-To: <498033@nixpkgs.nixlore.dev>
References: <498033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498033#issuecomment-7719533090
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215010727.DVfwPipXb6tiQGWolgQZ45Db-Lhg92Ps6hejPLzUnf8@z>

hey, great work! thank you for these changes

I'm trying to get [iceshrimp.net](https://iceshrimp.dev/) working on nixos (outside of docker) and it seems like I need a change introduced to `buildDotnetModule` (the ability to override its `addNuGetDeps` and `fetchNupkg` inside of that, check `ilspycmd`) that's already been merged but doesn't seem to be present on this branch (or at least not in a drop-in way)

do you mind rebasing this on master?
