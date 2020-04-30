From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not build stack projects that depend on hpack projects
Date: Thu, 30 Apr 2020 08:59:05 +0000
Message-ID: <84820.c621707133@nixpkgs.nixlore.dev>
In-Reply-To: <84820@nixpkgs.nixlore.dev>
References: <84820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84820#issuecomment-621707133
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stack 2.3.1 ships with a 'fix' that excludes packages that don't have cabal files from the lockfile https://github.com/commercialhaskell/stack/issues/5210
