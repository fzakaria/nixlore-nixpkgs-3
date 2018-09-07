From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Private Dependencies requiring Credential Authorisation - a discussion
Date: Fri, 07 Sep 2018 00:40:06 +0000
Message-ID: <46128.c419284586@nixpkgs.nixlore.dev>
In-Reply-To: <46128@nixpkgs.nixlore.dev>
References: <46128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46128#issuecomment-419284586
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That RFC appears to deal with how to actually store secrets in Nix, but doesn't address how these will be utilised by all the various fetch functionality along with preventing the need to special case every kins of authenticated fetching. Also whether a build can be paused by asking for elevated permissions similar to polkit.
