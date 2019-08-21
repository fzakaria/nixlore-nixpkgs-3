From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: fix imperative containers
Date: Wed, 21 Aug 2019 06:59:44 +0000
Message-ID: <67179.c523324899@nixpkgs.nixlore.dev>
In-Reply-To: <67179@nixpkgs.nixlore.dev>
References: <67179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67179#issuecomment-523324899
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could either use `recursiveUpdate` instead of `//` on the top merge, or simply `environment = unit.environment // ...` locally, if you want.
