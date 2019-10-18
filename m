From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oracle-instantclient: Fix path for darwin downloads
Date: Fri, 18 Oct 2019 00:36:18 +0000
Message-ID: <71268.r303615834@nixpkgs.nixlore.dev>
In-Reply-To: <71268@nixpkgs.nixlore.dev>
References: <71268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71268#pullrequestreview-303615834
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Downloads and builds correctly, but I cannot actually test this on `darwin`.

Worth noting:
- `perlPackages.DBDOracle` fails, though I'm pretty sure that was the case before this PR
- `phpPackages.oci8` builds successfully

Thank you for fixing this @jsamsa!

Reviewed-by: aanderse <aanderse@users.noreply.github.com>
