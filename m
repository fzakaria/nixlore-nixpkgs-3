From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: channels do not advance? (e.g. nixos-unstable-small)
Date: Sat, 09 May 2020 13:33:40 +0000
Message-ID: <86922.c626177061@nixpkgs.nixlore.dev>
In-Reply-To: <86922@nixpkgs.nixlore.dev>
References: <86922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86922#issuecomment-626177061
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only `nixpkgs-*` channels appear to make progress, although the `tested` jobs for the other channels do succeed. I also updated my system directly against a `nixpkgs` commit from one of the succeeding builds, it works just fine (everything was in cache, as expected).
