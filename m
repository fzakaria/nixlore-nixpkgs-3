From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] giac: 1.4.9 -> 1.5.0
Date: Sun, 09 Dec 2018 19:33:22 +0000
Message-ID: <51786.c445564629@nixpkgs.nixlore.dev>
In-Reply-To: <51786@nixpkgs.nixlore.dev>
References: <51786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51786#issuecomment-445564629
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also even smaller nitpicks (not necessary to fix those, just my preferences): I think the fixup commit should be merged with the update commit. And if the new dependencies are really optional, it would be nice to create a flag (default enable) for them.
