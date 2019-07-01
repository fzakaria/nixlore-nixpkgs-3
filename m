From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: add mkUnset, mkOverrideUnset
Date: Mon, 01 Jul 2019 22:27:28 +0000
Message-ID: <63553.r256582516@nixpkgs.nixlore.dev>
In-Reply-To: <63553@nixpkgs.nixlore.dev>
References: <63553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63553#pullrequestreview-256582516
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a very nice idea and as far as I can tell the implementation is fine. I would like to see a few tests under `lib/tests/modules`, though. Both to help verify that the implementation behaves as expected and to avoid future regressions.

Edit: I notice now that @Infinisil already asked for tests 🙂
