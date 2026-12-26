From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vrcadvert: dotnet 8 -> 10
Date: Sat, 26 Dec 2026 14:36:50 +0000
Message-ID: <607023.r6515100315@nixpkgs.nixlore.dev>
In-Reply-To: <607023@nixpkgs.nixlore.dev>
References: <607023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607023#pullrequestreview-6515100315
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we could potentially drop this software. IIRC, the primary consumer used to be [oscavmgr](https://github.com/galister/oscavmgr), but [since 26.8.0](https://github.com/galister/oscavmgr/releases/tag/v26.8.0), it does the job by itself.
