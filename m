From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: chown home on createHome
Date: Wed, 08 Mar 2017 00:06:37 +0000
Message-ID: <23623.c284902398@nixpkgs.nixlore.dev>
In-Reply-To: <23623@nixpkgs.nixlore.dev>
References: <23623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23623#issuecomment-284902398
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense given the docs. Leaving the docs aside, I'd expect this beahvior if `mutableUsers = false` but perhaps not otherwise.
