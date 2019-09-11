From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.sanic: 19.3.1 -> 19.6.3 (and fix websockets and other issues)
Date: Wed, 11 Sep 2019 17:53:51 +0000
Message-ID: <68321.c530492569@nixpkgs.nixlore.dev>
In-Reply-To: <68321@nixpkgs.nixlore.dev>
References: <68321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68321#issuecomment-530492569
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The datasette tests don't seem to be passing with this change. However, I updated datasette to the lastest version and it builds and passes the tests (sanic is no longer a dependency). [Here are the changes](https://github.com/wd15/nixpkgs/commit/9916b420124d0d9d20a0d2e8a295a3aa622f571d). Shall I try and add that into this PR or feel free to just duplicate?
