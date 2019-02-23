From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reclassify printer drivers erroneously marked as GPL
Date: Sat, 23 Feb 2019 23:05:41 +0000
Message-ID: <56218.c466709048@nixpkgs.nixlore.dev>
In-Reply-To: <56218@nixpkgs.nixlore.dev>
References: <56218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56218#issuecomment-466709048
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two different driver packages for these printer models: 

-  the CUPS wrapper drivers are GPL according to the Brother website.
-  the unfree LPR drivers (separate packages) are unfree and classified as such in nixpkgs

So the licenses on the "cupswrapper" packages are correct and should not be changed.
