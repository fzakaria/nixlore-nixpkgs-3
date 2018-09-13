From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Paperwork 1.2.4
Date: Thu, 13 Sep 2018 00:51:58 +0000
Message-ID: <46487.r154893864@nixpkgs.nixlore.dev>
In-Reply-To: <46487@nixpkgs.nixlore.dev>
References: <46487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46487#pullrequestreview-154893864
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me, thanks for the cleanups.

Given that the backend and frontend are now in one repositories it would probably make more sense to split out the source into a separate Nix expression file (eg. `source.nix`) and directly use `src = "${source}/paperwork-backend";` so that we don't need to set the source root anymore.

Reviewed-by: aszlig <aszlig@users.noreply.github.com>
