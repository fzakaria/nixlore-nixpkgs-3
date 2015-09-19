From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra builds Julia for the wrong architecture
Date: Sat, 19 Sep 2015 15:27:10 +0000
Message-ID: <9921.c141679529@nixpkgs.nixlore.dev>
In-Reply-To: <9921@nixpkgs.nixlore.dev>
References: <9921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9921#issuecomment-141679529
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The exact reason it is necessary to set `MARCH` is described [here](https://github.com/JuliaLang/julia/blob/master/DISTRIBUTING.md). This is all fixed as of 78634c7a547ad634976fd24a44eb477377de454a.
