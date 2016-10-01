From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerdns: removed PrivateTmp=true in serviceConfig
Date: Sat, 01 Oct 2016 16:09:43 +0000
Message-ID: <19136.c250920622@nixpkgs.nixlore.dev>
In-Reply-To: <19136@nixpkgs.nixlore.dev>
References: <19136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19136#issuecomment-250920622
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use bind because of split view and dns slaving and dnsmasq as a caching resolver + dhcp.
To become maintainer, just add your github username to `lib/maintainers.nix` and to the maintainer list in the powerdns package. Then I can merge everything in one shot.
