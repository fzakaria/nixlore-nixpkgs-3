From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: 0.0.71 -> 0.0.78
Date: Sat, 04 Apr 2020 22:19:56 +0000
Message-ID: <84284.r387763515@nixpkgs.nixlore.dev>
In-Reply-To: <84284@nixpkgs.nixlore.dev>
References: <84284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84284#pullrequestreview-387763515
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM.

Also to your question: To build clojure tools from source we would have to chase a ton of clojure/java dependencies down and package them up for nix first or accept that the package can't be built in sandbox mode.
Using the prepared uberjar is the pragmatic choice.
