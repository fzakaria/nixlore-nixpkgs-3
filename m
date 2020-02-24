From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: Revive the haproxy user and group
Date: Mon, 24 Feb 2020 01:40:37 +0000
Message-ID: <80904.c590143262@nixpkgs.nixlore.dev>
In-Reply-To: <80904@nixpkgs.nixlore.dev>
References: <80904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80904#issuecomment-590143262
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of having haproxy be responsible for reading the cert from a certain location, why not have a 3rd party service take care of it? That way you separate the concerns.
