From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot enable IPv6 for docker by configuration
Date: Sun, 02 Aug 2020 04:01:53 +0000
Message-ID: <68349.c667623470@nixpkgs.nixlore.dev>
In-Reply-To: <68349@nixpkgs.nixlore.dev>
References: <68349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68349#issuecomment-667623470
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rht I think the systemd files are not located at the standard location at `/etc/systemd/system` but in the nix store. Setting options via `virtualisation.docker.extraOptions`, but I haven't tried the ipv6 specific ones.
