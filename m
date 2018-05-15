From: "Semantimancer" <Semantimancer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configuration not kept after reboot
Date: Tue, 15 May 2018 21:21:03 +0000
Message-ID: <40533.c389317442@nixpkgs.nixlore.dev>
In-Reply-To: <40533@nixpkgs.nixlore.dev>
References: <40533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40533#issuecomment-389317442
X-GitHub-Login: Semantimancer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: After more digging, it seems my hardware-configuration.nix was somehow reset, such that it no longer mentions my boot directory. That certainly explains the problems I've been having, but I haven't found a solution just yet.

[Further explanation](https://www.reddit.com/r/NixOS/comments/8jfuuw/configuration_not_taking/dz1dhht)
