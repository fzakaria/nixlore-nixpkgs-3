From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: enable cgroup accounting
Date: Tue, 27 Aug 2019 13:23:08 +0000
Message-ID: <66922.c525298881@nixpkgs.nixlore.dev>
In-Reply-To: <66922@nixpkgs.nixlore.dev>
References: <66922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66922#issuecomment-525298881
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably still enable it in the module, so nix will complain to the user if they want to enable netdata, but manually disabled cgroup accounting.
