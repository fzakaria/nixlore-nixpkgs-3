From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunar-archive-plugin: 0.3.1 -> 0.4
Date: Sat, 08 Dec 2018 13:26:33 +0000
Message-ID: <51387.c445459115@nixpkgs.nixlore.dev>
In-Reply-To: <51387@nixpkgs.nixlore.dev>
References: <51387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51387#issuecomment-445459115
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, I came here through triage, and must say I don't understand the comments enough to get what is the current state of this PR is (is it wanted? what is the remaining work required?), so if you or @worldofpeace can comment on this it'd be great :)

If the author wants this version of `thunar-archive-plugin`, they must add it
under the attribute set `xfce-4-13`.
This particular version of `thunar-archive-plugin` should not be upgraded.
Same with #51438.
