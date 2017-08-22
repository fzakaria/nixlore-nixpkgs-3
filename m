From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages: default version 8.4pl6 -> 8.6
Date: Tue, 22 Aug 2017 08:57:32 +0000
Message-ID: <25826.c323963687@nixpkgs.nixlore.dev>
In-Reply-To: <25826@nixpkgs.nixlore.dev>
References: <25826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25826#issuecomment-323963687
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No opposition to reverting this commit. Can we keep `coq = coqPackages.coq` though? This would be enough to avoid the mistake I was trying to prevent in the future.
