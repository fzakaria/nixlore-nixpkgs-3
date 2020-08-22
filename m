From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Sat, 22 Aug 2020 11:00:29 +0000
Message-ID: <49413.c678626556@nixpkgs.nixlore.dev>
In-Reply-To: <49413@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#issuecomment-678626556
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also removed `streaming.nix` and modified the module to automatically extract the relevant settings from the sample configuration in Epgstation source.

commit: https://github.com/NixOS/nixpkgs/pull/49413/commits/3da2a49a42b8fcffd675c48ef5338d3fe59d28fc
