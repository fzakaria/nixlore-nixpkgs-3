From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minio: allow multiple data directories for erasure coding
Date: Thu, 29 Aug 2019 16:33:27 +0000
Message-ID: <67684.r281581796@nixpkgs.nixlore.dev>
In-Reply-To: <67684@nixpkgs.nixlore.dev>
References: <67684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67684#pullrequestreview-281581796
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I have no `minio` specific knowledge. I don't even know what the application is. Consider my opinion with this in mind.

Maybe `dataDir` isn't what you're looking for and you want a new `erasureDir` option instead (with an added assert that there are at least 4 items in the list).
