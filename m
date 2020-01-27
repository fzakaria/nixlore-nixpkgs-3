From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkFarmFromDrvs: Add a trivial builder to create a linkFarm from a list of derivations
Date: Mon, 27 Jan 2020 18:08:02 +0000
Message-ID: <70154.c578877561@nixpkgs.nixlore.dev>
In-Reply-To: <70154@nixpkgs.nixlore.dev>
References: <70154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70154#issuecomment-578877561
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What’s the difference to `symlinkJoin "name" { paths = [ drv1 drv2 … ]; }`?
