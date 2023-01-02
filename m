From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: Custom ACME endpoint
Date: Mon, 02 Jan 2023 22:23:12 +0000
Message-ID: <72007.c1369247391@nixpkgs.nixlore.dev>
In-Reply-To: <72007@nixpkgs.nixlore.dev>
References: <72007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72007#issuecomment-1369247391
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we refactor the `production` option to influence `server`, or maybe just deprecate it alltogether?

I don't think it was an improvement to the module to remove the option entirely. You can't remember the server URL and when testing you often want to switch to the staging server to not trigger the lets encrypt rate limit.
