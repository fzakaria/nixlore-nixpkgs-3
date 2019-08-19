From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: 16.0.3 -> 16.0.4
Date: Mon, 19 Aug 2019 21:48:30 +0000
Message-ID: <66979.c522767278@nixpkgs.nixlore.dev>
In-Reply-To: <66979@nixpkgs.nixlore.dev>
References: <66979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66979#issuecomment-522767278
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason to make the copy, as compared to just using the extracted zip directly (using `fetchzip`)?

I've been using the latter (fetchzip approach) and seems to work for me... here's what I'm suggesting: https://github.com/dtzWill/nixpkgs/blob/81829983dc09836229393e63b934ccb4fcadf6d7/pkgs/servers/nextcloud/default.nix .  Update mechanically looks good, will report back if make it through to testing but don't hold it waiting for me :).
