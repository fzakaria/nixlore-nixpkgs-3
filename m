From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] New packages for luabind, stxxl and osrm-backend
Date: Fri, 20 Mar 2015 22:14:23 +0000
Message-ID: <6867.c84167555@nixpkgs.nixlore.dev>
In-Reply-To: <6867@nixpkgs.nixlore.dev>
References: <6867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6867#issuecomment-84167555
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman Looking deeper, the only reason I can see against moving luabind into luaPackages is it has a host of patches, and I'm not sure where they'd live if it went into lua-packages.nix. top-level/ seems to be devoid of patches, so I assumed they are not welcome there.
