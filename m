From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: add support for default routing
Date: Thu, 09 Nov 2017 05:25:53 +0000
Message-ID: <31250.r75332401@nixpkgs.nixlore.dev>
In-Reply-To: <31250@nixpkgs.nixlore.dev>
References: <31250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31250#pullrequestreview-75332401
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We already have the `allowedIPsAsRoutes` option that disables adding routes to the default routing table. Also, all commands can be executed in the `postSetup` script option.

Exposing the fwmark wg setting as a NixOS option and setting the mentioned options to the specific use case would be a better solution IMHO.
