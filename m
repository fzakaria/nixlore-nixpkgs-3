From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Shared libuv in io.js and Node.js
Date: Mon, 23 Feb 2015 10:25:01 +0000
Message-ID: <6513.c75518774@nixpkgs.nixlore.dev>
In-Reply-To: <6513@nixpkgs.nixlore.dev>
References: <6513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6513#issuecomment-75518774
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman any idea what to do with `bin-` prefix for Node/io.js packages that also have binaries? Node packages and io.js packages will still conflict for this… maybe they should be renamed `bin-node-*` and `bin-iojs-*` (or even drop the `bin-` in the case we always prefix with `node` or `iojs`)?
