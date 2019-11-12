From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] mariadb-connector-c: reduce closure size
Date: Tue, 12 Nov 2019 23:08:17 +0000
Message-ID: <71860.c553159267@nixpkgs.nixlore.dev>
In-Reply-To: <71860@nixpkgs.nixlore.dev>
References: <71860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71860#issuecomment-553159267
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on the flip side, if a package wants to use a different version of openssl, then I'm not sure if they will get the one they explicitly wanted, or the one that was propagated?

I may not fully understand the circumstances in which mariadb-connector-c can to be used, but seems weird to me if I'm implicitly receiving dependencies like zlib or openssl, even though I don't have them as a direct dependency
