From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gimp3: init at 3.0.2
Date: Fri, 16 Dec 2022 11:26:12 +0000
Message-ID: <67576.c1354592879@nixpkgs.nixlore.dev>
In-Reply-To: <67576@nixpkgs.nixlore.dev>
References: <67576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67576#issuecomment-1354592879
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. We already experienced this with Glimpse GIMP fork.
Not to mention that it would break git history/git blame, which adds to the pain when debugging.

Given that it is trivial to use packages from separate branches in Nix, I do not think the downsides are worth it.
