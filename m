From: "juliendehos" <juliendehos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zimreader: update for using tntnet-2.2.1 ?
Date: Thu, 18 Aug 2016 14:32:54 +0000
Message-ID: <17815.c240741753@nixpkgs.nixlore.dev>
In-Reply-To: <17815@nixpkgs.nixlore.dev>
References: <17815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17815#issuecomment-240741753
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The openzim project is not hosted on github so I can't fork or create a PR easily. By the way, in the `README.md`, the openzim developers present zimreader as "Old code, provided for archive purposes", so I won't disturb them with my patch. The openzim project has a zimreader-java which is still maintained and may supersede zimreader, but I know nothing about java....

In my opinion, we can merge this PR now to avoid multiple versions of tntnet and just remove zimreader later if someone propose a package of zimreader-java.
