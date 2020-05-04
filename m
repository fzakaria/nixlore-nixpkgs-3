From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: fix and enable `fishConfig` test
Date: Mon, 04 May 2020 19:31:55 +0000
Message-ID: <86802.c623660508@nixpkgs.nixlore.dev>
In-Reply-To: <86802@nixpkgs.nixlore.dev>
References: <86802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86802#issuecomment-623660508
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any way to avoid having the derivation for `fish` itself be `let`-bound? It certainly makes it easier for the `fishConfig` test to refer to paths inside the derivation, but I wonder if there's a better way.

Putting it in a `let` is perfectly fine.
