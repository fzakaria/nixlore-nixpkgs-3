From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] torch: add expression for Torch7 the machine-learning framework
Date: Mon, 21 Mar 2016 10:03:35 +0000
Message-ID: <13913.c199208031@nixpkgs.nixlore.dev>
In-Reply-To: <13913@nixpkgs.nixlore.dev>
References: <13913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13913#issuecomment-199208031
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis failed to run the build due to some unrelated file `.../chromium/source/update.nix` which is missing. Could you please re-check?

Besides that, I think the request is ready for merging. It now shares luajit with luajitPackages which is an instance of luaPackages. This way, we may combine packages installed into ~/.luarocks with torch libaraies.
