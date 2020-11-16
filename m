From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Taffybar/Haskell GI packages broken
Date: Mon, 16 Nov 2020 03:10:33 +0000
Message-ID: <63500.c727708829@nixpkgs.nixlore.dev>
In-Reply-To: <63500@nixpkgs.nixlore.dev>
References: <63500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63500#issuecomment-727708829
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvl This PR needs to get through stackage:

https://github.com/commercialhaskell/stackage/pull/5653

This will require some changes to taffybar itself, where the version of some gi packages need to be bumped, and some small code changes need to be made. If you make the relevant code changes I can definitely merge and release a new version of taffybar quickly.
