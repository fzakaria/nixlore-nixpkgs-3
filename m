From: "sachin-sankar" <sachin-sankar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless-mcp: init at 0.7.1
Date: Tue, 15 Dec 2026 19:41:32 +0000
Message-ID: <596104.c7747517926@nixpkgs.nixlore.dev>
In-Reply-To: <596104@nixpkgs.nixlore.dev>
References: <596104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596104#issuecomment-7747517926
X-GitHub-Login: sachin-sankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I am curious if we can somehow get the deps.json file dynamically? [@Guelakais](https://github.com/Guelakais)
> 
> As far as I know, the package should already handle that. The internal NixOS NuGet framework includes a corresponding update script that is already integrated.

So do we have to update the hashes in `pkgs/by-name/pa/paperless-mcp/paperlessMCP-deps.json` file  on each package update?
