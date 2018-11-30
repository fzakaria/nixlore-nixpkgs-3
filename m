From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update.nix: Run update scripts in parallel
Date: Fri, 30 Nov 2018 16:36:05 +0000
Message-ID: <50977.r180347183@nixpkgs.nixlore.dev>
In-Reply-To: <50977@nixpkgs.nixlore.dev>
References: <50977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50977#pullrequestreview-180347183
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please update the commit message describing the relevant changes:
- runs in parallel
Change in semantics:
- update script needs to be an executable
- updateScript is a list
