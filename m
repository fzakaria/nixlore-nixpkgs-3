From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Kernkonzept ham
Date: Tue, 30 Apr 2019 20:53:41 +0000
Message-ID: <60425.c488111771@nixpkgs.nixlore.dev>
In-Reply-To: <60425@nixpkgs.nixlore.dev>
References: <60425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60425#issuecomment-488111771
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes we always accept new packages to stable releases @herrwiese.

The procedure is outlined in https://nixos.org/nixpkgs/manual/#submitting-changes-stable-release-branches
So just base your pr off `release-19.03` and cherry-pick the commits from master.
