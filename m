From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK3 apps have no widget themes
Date: Tue, 02 Dec 2014 18:02:40 +0000
Message-ID: <5053.c65274866@nixpkgs.nixlore.dev>
In-Reply-To: <5053@nixpkgs.nixlore.dev>
References: <5053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5053#issuecomment-65274866
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of the problem is that `GTK_DATA_PREFIX` takes a single path only, not a list of paths.
