From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] mariadb-connector-c: reduce closure size
Date: Wed, 13 Nov 2019 04:08:58 +0000
Message-ID: <71860.c553230044@nixpkgs.nixlore.dev>
In-Reply-To: <71860@nixpkgs.nixlore.dev>
References: <71860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71860#issuecomment-553230044
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a correctness standpoint, propagatedBuildInputs isn't what you want when cross compiling, as it will propagate openssl and zlib of a different architecture
