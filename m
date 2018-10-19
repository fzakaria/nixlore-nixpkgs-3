From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: init as package
Date: Fri, 19 Oct 2018 10:55:34 +0000
Message-ID: <48122.c431325169@nixpkgs.nixlore.dev>
In-Reply-To: <48122@nixpkgs.nixlore.dev>
References: <48122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48122#issuecomment-431325169
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I talked with Eelco a bit and his main objection was to move the scripts outside of the nixos folder. It's a data locality problem.

After NixCon I'll do another attempt where the packages are in pkgs/ but leaving the scripts in the nixos/ folder. And only port the ones that have an actual use-case.
