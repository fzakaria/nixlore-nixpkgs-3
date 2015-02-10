From: "marcinfalkiewicz" <marcinfalkiewicz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing `nixos-rebuild switch` because of long networking.extraHosts
Date: Tue, 10 Feb 2015 10:23:54 +0000
Message-ID: <6276.c73676600@nixpkgs.nixlore.dev>
In-Reply-To: <6276@nixpkgs.nixlore.dev>
References: <6276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6276#issuecomment-73676600
X-GitHub-Login: marcinfalkiewicz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's bash limitation. Also, its better to use **dnsmasq** for hosts filters instead hammering all the entries into _/etc/hosts_.
