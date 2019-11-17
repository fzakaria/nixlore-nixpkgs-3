From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Add background option to dhcpcd
Date: Sun, 17 Nov 2019 01:52:57 +0000
Message-ID: <58526.r317997016@nixpkgs.nixlore.dev>
In-Reply-To: <58526@nixpkgs.nixlore.dev>
References: <58526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58526#pullrequestreview-317997016
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Although I'm not a fan of effectively disabling `network-online.target`, exposing this configuration option explicitly does make sense to me instead of hardcoding it into the commandline. Thanks!

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
