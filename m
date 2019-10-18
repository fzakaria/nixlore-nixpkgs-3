From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.4.0 -> 1.4.1
Date: Fri, 18 Oct 2019 21:24:20 +0000
Message-ID: <71360.c543954870@nixpkgs.nixlore.dev>
In-Reply-To: <71360@nixpkgs.nixlore.dev>
References: <71360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71360#issuecomment-543954870
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unit tests seem to fail on Darwin. [It doesn't seem new though](https://github.com/NixOS/nixpkgs/pull/66814/checks?check_run_id=196389494).
Perhaps should this platform be blacklisted for this package?
