From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Deprecate types.loaOf
Date: Mon, 06 Jan 2020 15:52:49 +0000
Message-ID: <63103.r338723325@nixpkgs.nixlore.dev>
In-Reply-To: <63103@nixpkgs.nixlore.dev>
References: <63103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63103#pullrequestreview-338723325
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Force push was just conflict resolution.

@rnhmjoj I believe this change is good, as mentioned we need a release note.
If docbook inconveniences you, I can translate your markups if that would be convenient for you.

If you could make the note similar to how our warning works in `types.nix`, explains how and why `loaOf` is deprecated and how code should be changed to not use it. And what phase of deprecation we're in, I believe it's not removed and code that uses it should work as it has.

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
