From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngspice: Fix regression due to missing X libs
Date: Thu, 16 Aug 2018 10:15:21 +0000
Message-ID: <41890.c413495470@nixpkgs.nixlore.dev>
In-Reply-To: <41890@nixpkgs.nixlore.dev>
References: <41890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41890#issuecomment-413495470
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timor I just tried cherry-picking this fix but by itself it doesn't seem to fix the package on 18.03, the `ngspice` binary still doesn't build. 

A proper fix would need to incorporate some of the other changes made between 18.03 and master. I don't have time for that. Feel free to fix the package on 18.03 and open a pull request based on the release-18.03 branch.
