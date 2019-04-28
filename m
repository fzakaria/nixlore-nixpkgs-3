From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Add passthru.updateScript to gnome pkgs
Date: Sun, 28 Apr 2019 18:42:01 +0000
Message-ID: <60198.c487404950@nixpkgs.nixlore.dev>
In-Reply-To: <60198@nixpkgs.nixlore.dev>
References: <60198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60198#issuecomment-487404950
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really, no. I'd like to mark them as "non maintained" or "abandoned" somehow, so that it's obvious in nixpkgs.
I think this would be useful in general. Then other general update scripts could ignore those packages.
What would you think if I added a message to `meta.knownVulnerabilities`?
