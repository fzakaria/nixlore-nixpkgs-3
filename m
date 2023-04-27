From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SteamPlay Compatibility Tools: Proton-GE, Boxtron, Roberta, Luxtorpeda
Date: Thu, 27 Apr 2023 21:57:03 +0000
Message-ID: <73323.c1526570128@nixpkgs.nixlore.dev>
In-Reply-To: <73323@nixpkgs.nixlore.dev>
References: <73323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73323#issuecomment-1526570128
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> PS: the proton package gets autoupdated by a Github action, so you may have to reselect that after updates in steam.

Just updated NixOS channel and I can no longer select GE-Proton-7-55 in compatibility tab in due to:
```
Proton: Prefix has an invalid version?! You may want to back up user files and delete this prefix.
```
What's the correct way of fixing this in Nix?
