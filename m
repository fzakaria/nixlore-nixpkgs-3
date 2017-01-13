From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: remove runtime dependency on go
Date: Fri, 13 Jan 2017 10:33:37 +0000
Message-ID: <21852.c272412006@nixpkgs.nixlore.dev>
In-Reply-To: <21852@nixpkgs.nixlore.dev>
References: <21852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21852#issuecomment-272412006
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe extend `nuke-references` package with `blacklist-refs`? The current `nuke-refs` kills everything except a whitelist, so a symmetrical script to kill only things from the blacklist could be a good match.
