From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Minimal: Add top-level for a minimal Python 3 build
Date: Mon, 19 Aug 2019 07:35:09 +0000
Message-ID: <66762.c522449855@nixpkgs.nixlore.dev>
In-Reply-To: <66762@nixpkgs.nixlore.dev>
References: <66762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66762#issuecomment-522449855
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another great use case for this would distributing minimal  docker images as well. I would love to use nix to package docker images  as it's much more composable than docker files.

Would you use a python without tls support in a docker container? I would quickly run into problems when communicating with external services.
