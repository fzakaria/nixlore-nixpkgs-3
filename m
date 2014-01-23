From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: add support for altcoins, add litecoin, namecoin and dogecoin, add nixos module
Date: Thu, 23 Jan 2014 08:44:13 +0000
Message-ID: <1375.c33106057@nixpkgs.nixlore.dev>
In-Reply-To: <1375@nixpkgs.nixlore.dev>
References: <1375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1375#issuecomment-33106057
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well yes, if somebody wants to add a lot of altcoins it gets ugly. I
thought about chromium approach where you manly switch sources, but it
turns out that you quickly find coins where you need to override some
phase. I could do similar as ruby does(having overrides file), but still, i
don't see a big improvement. Btw, thanks for namecoin ;)
On Jan 23, 2014 8:35 AM, "James Cook" notifications@github.com wrote:

> BTW, it would be nice if the headless and GUI versions had different
> package names, to make it easier to choose one with nix-env -i.
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/1375#issuecomment-33102836
> .
