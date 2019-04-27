From: "BenBals" <BenBals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lorri: reserve attribute name
Date: Sat, 27 Apr 2019 15:10:37 +0000
Message-ID: <60268.c487293810@nixpkgs.nixlore.dev>
In-Reply-To: <60268@nixpkgs.nixlore.dev>
References: <60268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60268#issuecomment-487293810
X-GitHub-Login: BenBals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would adding a package named lorri-unstable (alpha/beta) be a solution? Or is there a technical reason lorri can't be in nixpkgs?

Then adding a hint when trying to install lorri wouldn't be such a weird precedent. I would be like a "did you mean..'" with some extra info about package state.
