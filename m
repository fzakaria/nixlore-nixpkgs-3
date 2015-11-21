From: "martinvahi" <martinvahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs Upstream Dependencies are Offline or Their Declared hash Differs from Actual hash
Date: Sat, 21 Nov 2015 13:15:16 +0000
Message-ID: <11177.c158639350@nixpkgs.nixlore.dev>
In-Reply-To: <11177@nixpkgs.nixlore.dev>
References: <11177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11177#issuecomment-158639350
X-GitHub-Login: martinvahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, thank You all/both for Your answers. I took a second look at the mailing list digests and it seems that indeed, replies to my both letters are present, but my own letter seems to be omitted, as described by vcunat. However, what regards to the nixpkgs packages that download upstream dependencies as part of their build process, then it seems to me that I have to create some utility for myself that classifies the different nixpkgs packages, generates a list of pacakges that can be classified as "Nix-contained". The utility would act on the nixpkgs packages a bit like the [PricewaterhouseCoopers](http://www.pwc.com/) acts on companies, giving them marks in different categories. 

To avoid re-implementing a wheel, does there exist some utility that tries to do something similar already?
