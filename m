From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pump.io: git-2015-11-09 -> 1.0.0
Date: Sat, 17 Sep 2016 21:47:46 +0000
Message-ID: <18697.c247810129@nixpkgs.nixlore.dev>
In-Reply-To: <18697@nixpkgs.nixlore.dev>
References: <18697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18697#issuecomment-247810129
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK thanks @svanderburg, new version is pushed.

Do you know if there's anything better I can do about the extra database backend dependencies that this app has? If I simply list them in `node-packages.json` like `["pump.io", "databank-mongodb", "databank-redis", ...]`, they are not accessible by pump.io because they aren't within its `node_modules`.
