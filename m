From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] mariadb-connector-c: reduce closure size
Date: Tue, 12 Nov 2019 20:37:54 +0000
Message-ID: <71860.c553103457@nixpkgs.nixlore.dev>
In-Reply-To: <71860@nixpkgs.nixlore.dev>
References: <71860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71860#issuecomment-553103457
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the problem with propagatedBuildInputs is that downstream dependencies (past direct dependencies) can still receive buildInputs
