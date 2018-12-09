From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtualbox: 5.2.14 -> 5.2.22
Date: Sun, 09 Dec 2018 19:23:32 +0000
Message-ID: <51669.c445563884@nixpkgs.nixlore.dev>
In-Reply-To: <51669@nixpkgs.nixlore.dev>
References: <51669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51669#issuecomment-445563884
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe. The failure is a bit weird, I'm not sure why it the whole patchPhase isn't logged. But I'm guessing  this must (edit: it isn't) be the failing line: https://github.com/NixOS/nixpkgs/blob/66829ce40e86ae95e3f566ca3ee2a91fa6706f5c/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix#L76

So it could be that we just need to change the directory name?
