From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysideTools: fix compilation
Date: Mon, 18 Mar 2019 10:52:17 +0000
Message-ID: <57850.c473861770@nixpkgs.nixlore.dev>
In-Reply-To: <57850@nixpkgs.nixlore.dev>
References: <57850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57850#issuecomment-473861770
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the case of ZHF it's most likely that a committer will backport your pr for you (though they really should make use of ofborg).

Additionally it needs to backported in this manner https://nixos.org/nixpkgs/manual/#submitting-changes-stable-release-branches

Don't fret though, I'll merge and backport  #57108 :+1:
