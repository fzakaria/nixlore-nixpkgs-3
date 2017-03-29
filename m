From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go build seems to operate entirely in its $out directory, preventing debugging
Date: Wed, 29 Mar 2017 12:02:20 +0000
Message-ID: <6462.c290068690@nixpkgs.nixlore.dev>
In-Reply-To: <6462@nixpkgs.nixlore.dev>
References: <6462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6462#issuecomment-290068690
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can only say that `buildGoPackage` is broken anyway and should probably receive an overhaul.
