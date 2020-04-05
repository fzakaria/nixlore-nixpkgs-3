From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.persistent-postgresql: don't check
Date: Sun, 05 Apr 2020 07:20:11 +0000
Message-ID: <84272.c609371209@nixpkgs.nixlore.dev>
In-Reply-To: <84272@nixpkgs.nixlore.dev>
References: <84272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84272#issuecomment-609371209
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right sorry. Not sure why I missed it few moments ago. IRemoving `allowBroken` did not work for me because I had it already cached in nix-store on my machine but I must have missed the line in yaml.
