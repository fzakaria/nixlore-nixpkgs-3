From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing 0.11.25 -> 0.12.2
Date: Wed, 25 Nov 2015 11:01:22 +0000
Message-ID: <10952.c159572233@nixpkgs.nixlore.dev>
In-Reply-To: <10952@nixpkgs.nixlore.dev>
References: <10952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10952#issuecomment-159572233
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spend some time going through this.

I thought extracting the application packages back into the pkgs/applications tree would be reasonable. But then I stumbled over the recursive inheritance of the syncthing-lib package for the relay server. 

I'm not out of time for this today. Stuff has been more fun in the past for me. Spending this time for restructuring for a "simple" version update, well ...
