From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curaLulzbot: Fix build breakage around OpenMP compatibility
Date: Tue, 31 Mar 2020 22:28:48 +0000
Message-ID: <83604.c606918416@nixpkgs.nixlore.dev>
In-Reply-To: <83604@nixpkgs.nixlore.dev>
References: <83604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83604#issuecomment-606918416
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do I file a separate PR? (It's a clean cherry-pick).

@charles-dyfis-net Yes, separate PR against `release-20.03`, ideally with a `[20.03]` PR in the title, and using `git cherry-pick -x`.
