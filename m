From: "ericbmerritt" <ericbmerritt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Elixir support
Date: Mon, 25 Apr 2016 15:54:36 +0000
Message-ID: <14858.c214413847@nixpkgs.nixlore.dev>
In-Reply-To: <14858@nixpkgs.nixlore.dev>
References: <14858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14858#issuecomment-214413847
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm There is one potentially breaking change here and that is the change in the namespace from `erlangPackages` to `beamPackages`. All of those occurrences have been fixed in the nixpkgs repo, but if there are private channels or things like that it will break. We documented the new format in the manual, so hopefully it will be easy for someone that encounters this to fix the problem. All the rest of the functionality is new functionality.
