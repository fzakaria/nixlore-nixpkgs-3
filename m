From: "robertodr" <robertodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TeXLive package collections not found
Date: Sat, 07 Apr 2018 17:17:46 +0000
Message-ID: <38559.c379485165@nixpkgs.nixlore.dev>
In-Reply-To: <38559@nixpkgs.nixlore.dev>
References: <38559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38559#issuecomment-379485165
X-GitHub-Login: robertodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I was grepping into the same file from another revision :man_facepalming: It seems the packages into the missing collections have been subsumed into other collections, I'll try to patch up my `configuration.nix` accordingly. Sorry for the noise!
