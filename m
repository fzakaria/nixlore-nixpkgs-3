From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport 18.09] nixos/networkmanager: fix VPN plugin service definition targets
Date: Sat, 08 Sep 2018 12:41:49 +0000
Message-ID: <46358.c419639316@nixpkgs.nixlore.dev>
In-Reply-To: <46358@nixpkgs.nixlore.dev>
References: <46358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46358#issuecomment-419639316
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli thanks for doing this. But there's no need to open a separate PR for a simple cherry-pick , just mention on the `master` PR that it needs backporting. 
In the future, if you cherry-pick from master, please use `git cherry-pick -x` to include a reference to the original commit for better traceability. 

Cherry-picked from master to 18.09 in 43c9869dc57
