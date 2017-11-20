From: "earldouglas" <earldouglas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arangodb: Add a NixOS service
Date: Mon, 20 Nov 2017 23:14:46 +0000
Message-ID: <31880.c345863269@nixpkgs.nixlore.dev>
In-Reply-To: <31880@nixpkgs.nixlore.dev>
References: <31880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31880#issuecomment-345863269
X-GitHub-Login: earldouglas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my first crack at this, so it probably needs extra scrutiny.

I based the server arguments on https://github.com/arangodb/arangodb/blob/v3.2.3/scripts/startArangoDBClusterLocal.sh
