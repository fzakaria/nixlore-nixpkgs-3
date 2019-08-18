From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Minimal: Add top-level for a minimal Python 3 build
Date: Sun, 18 Aug 2019 22:29:23 +0000
Message-ID: <66762.c522362050@nixpkgs.nixlore.dev>
In-Reply-To: <66762@nixpkgs.nixlore.dev>
References: <66762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66762#issuecomment-522362050
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The python3Minimal derivation got down to 23MiB:

A fantastic size reduction! :tada: 
We're now at a size reduction of ~41%.

> Of course, removing .pyc files might have large performance impacts, but that seems to be how small we can get (by not changing compiler flags etc.)

This will only affect startup performance, runtime performance is the same.
