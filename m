From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Shared libuv in io.js and Node.js
Date: Sun, 22 Feb 2015 12:59:55 +0000
Message-ID: <6513.c75434359@nixpkgs.nixlore.dev>
In-Reply-To: <6513@nixpkgs.nixlore.dev>
References: <6513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6513#issuecomment-75434359
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis build was apparently killed; on my side, `nox-review wip` failed because the disk is full (I'm building inside a 8 GiB VM)… it was trying to build Haskell packages, which I don't really understand (maybe because of the new libuv version?).
