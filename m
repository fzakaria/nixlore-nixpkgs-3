From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iana-etc: 2.30 -> 20170317
Date: Sun, 19 Mar 2017 20:57:41 +0000
Message-ID: <24053.c287646950@nixpkgs.nixlore.dev>
In-Reply-To: <24053@nixpkgs.nixlore.dev>
References: <24053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24053#issuecomment-287646950
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* the package does not install xml into the nix store (I want to keep the xml as the project might be interesting for other people as well) 
* Duplicate entries are fixed. 
* This pull request does not contain python code, just data (and tries not to win a code golfing challenge)
* The travis job is not pointless as it make it easier to track updates and I get emails if things start failing.
