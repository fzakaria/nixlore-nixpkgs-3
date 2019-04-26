From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 19.03: Awesome Window Manager exposes lgi incorrectly in its LUA_PATH (regression)
Date: Fri, 26 Apr 2019 20:21:31 +0000
Message-ID: <60232.c487188987@nixpkgs.nixlore.dev>
In-Reply-To: <60232@nixpkgs.nixlore.dev>
References: <60232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60232#issuecomment-487188987
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would be great, yes! I expect accepting it to be no problem, but will want to take a look at it first ;).
The `?.lua` added during the build was my non-lua-expert attempt to fix build failure that occurred without it re:finding files in the awesome source itself.
It's possible I was overestimating the significance of awesome's self-diagnostics as you mention, sorry.  Fixes welcome, thanks!
