From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: 3.30.1 -> 3.31.0 (security)
Date: Wed, 22 Jan 2020 20:58:07 +0000
Message-ID: <78320.c577382226@nixpkgs.nixlore.dev>
In-Reply-To: <78320@nixpkgs.nixlore.dev>
References: <78320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78320#issuecomment-577382226
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still needs to go to staging, I think. Otherwise all of master is blocked for a while, and if there was some critical fix to some other thing that didn’t cause so many rebuilds, it wouldn’t be able to get through as quickly as it should be able to because of all the SQLite rebuilds.

Ok, will rebase and update the PR.
