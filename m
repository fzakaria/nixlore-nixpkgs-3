From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: 4.14.1 -> 4.14.2
Date: Fri, 24 Aug 2018 04:24:56 +0000
Message-ID: <45535.c415647271@nixpkgs.nixlore.dev>
In-Reply-To: <45535@nixpkgs.nixlore.dev>
References: <45535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45535#issuecomment-415647271
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's weird but it's somewhat valid. python27Packages.rpm is pkgs.rpm with that particular version of python. Still I should probably look into why this silliness is happening.

@GrahamcOfBorg build rpm
