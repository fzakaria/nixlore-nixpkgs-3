From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apparmor aa-complain
Date: Thu, 08 Jun 2017 11:16:35 +0000
Message-ID: <26463.c307074063@nixpkgs.nixlore.dev>
In-Reply-To: <26463@nixpkgs.nixlore.dev>
References: <26463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26463#issuecomment-307074063
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, /etc/apparmor and /etc/apparmor.d directories do not exist on my system.
\#nix-env -i apparmor-profiles seems to install these data into the user store ie /nix/store/...user-environment../
I suspect i need a little bit more configuration. Any ideas?
