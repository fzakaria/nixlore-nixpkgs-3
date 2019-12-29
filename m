From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] certbot: 0.39.0 -> 1.0.0
Date: Sun, 29 Dec 2019 23:00:08 +0000
Message-ID: <75663.c569549933@nixpkgs.nixlore.dev>
In-Reply-To: <75663@nixpkgs.nixlore.dev>
References: <75663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75663#issuecomment-569549933
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python37Packages.hass-nabucasa
tested the issue, seems like yarl does not build with python38 (but python37)
