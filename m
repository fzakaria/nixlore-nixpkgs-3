From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpfpm: revert #63156
Date: Sat, 29 Jun 2019 21:07:18 +0000
Message-ID: <63931.r256050546@nixpkgs.nixlore.dev>
In-Reply-To: <63931@nixpkgs.nixlore.dev>
References: <63931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63931#pullrequestreview-256050546
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Moving both socket paths to /run ensures that when running with `ProtectSystem = strict` (which I do), the socket can still be created
