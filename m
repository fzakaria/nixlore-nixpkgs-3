From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildStackProject: fails downloading resolver
Date: Fri, 24 Nov 2017 22:45:32 +0000
Message-ID: <32005.c346903580@nixpkgs.nixlore.dev>
In-Reply-To: <32005@nixpkgs.nixlore.dev>
References: <32005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32005#issuecomment-346903580
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if you can get stack to do the 100% deterministic build plan as a fixed output derivation, do the actual Haskell dependency building as another derivation, and finally have the stack project on top of all that.

EDIT: wording
