From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Mon, 04 Apr 2022 19:08:00 +0000
Message-ID: <56227.c1087912359@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-1087912359
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is currently holding this PR back?

It has too many changes, one of which is not viable: use flags. See start of discussion.

Some changes are viable, but are better applied in separate PRs.

Furthermore, the author seems to have stopped contributing to Nixpkgs.

As such, it seems better to close this PR than to leave it open. It can be reopened if the author reduces the scope of the changes, although a split into smaller PRs is to be preferred.
