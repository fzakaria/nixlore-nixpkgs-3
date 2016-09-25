From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow configuration of events{} block in nginx module
Date: Sun, 25 Sep 2016 22:35:20 +0000
Message-ID: <18961.r1462139@nixpkgs.nixlore.dev>
In-Reply-To: <18961@nixpkgs.nixlore.dev>
References: <18961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18961#pullrequestreview-1462139
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

nginx needs an `events` block to be present, so that commit fixed the common case, I agree that this should be configurable but this revert causes more harm than it fixes.
