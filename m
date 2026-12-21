From: "MoritzR" <MoritzR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] quarkus: 3.40.1.1 -> 4.0.1
Date: Mon, 21 Dec 2026 20:09:21 +0000
Message-ID: <594512.c7925043544@nixpkgs.nixlore.dev>
In-Reply-To: <594512@nixpkgs.nixlore.dev>
References: <594512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594512#issuecomment-7925043544
X-GitHub-Login: MoritzR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Works well, can you bump it to 4.0.2.1 pls ? :D

Ha, let me actually cancel this PR. Since 4.0.2 quarkus is shipping the cli jar from their releases page again and the bot already picked that up and opened a PR here: https://github.com/NixOS/nixpkgs/pull/601370
Not sure why it is not bumping to 4.0.2.1, though. Still I would rather add it to the bots PR or afterwards.

The non-version related changes of this PR (jdk_headless, stdenvNoCC, test) I will open as a separate PR later.
