From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wire-desktop: linux 3.10.2904 -> 3.11.2912
Date: Sun, 03 Nov 2019 21:21:22 +0000
Message-ID: <72375.c549179912@nixpkgs.nixlore.dev>
In-Reply-To: <72375@nixpkgs.nixlore.dev>
References: <72375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72375#issuecomment-549179912
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace, let me know if I can somehow help with that. Should I open a PR on the 19.09 branch too, for example? Anything specific you want me to keep an eye out for in the changelogs?

Yep, opening a PR to the 19.09 branch with commit `git cherry-pick -x` would be great.
As for the changelogs, only serious breaking change.
Because it's like a web app, we'll probably keep an exception open for it as far as backports. IIRC this app would break at a certain point of being out of date, or if they changed something in their servers.
