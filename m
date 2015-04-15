From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoip: Install geolite database by default
Date: Wed, 15 Apr 2015 21:40:13 +0000
Message-ID: <7401.c93576871@nixpkgs.nixlore.dev>
In-Reply-To: <7401@nixpkgs.nixlore.dev>
References: <7401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7401#issuecomment-93576871
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, this commit causes a couple of unnessecary rebuilds for programs, that depend on just the library. The way around this would be to split the geoiplookup commands out from the library and have only them depend on the database. Would that be desirable?
