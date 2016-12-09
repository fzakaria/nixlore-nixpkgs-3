From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipelight lacks mozilla plugin
Date: Fri, 09 Dec 2016 15:10:57 +0000
Message-ID: <21004.c266036557@nixpkgs.nixlore.dev>
In-Reply-To: <21004@nixpkgs.nixlore.dev>
References: <21004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21004#issuecomment-266036557
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a few URLs `pipelight` uses are out-of-date even in the 
upstream master… Any ideas where to get a fresher `install-dependency`
script? Or maybe you are willing to update the upstream script so we can
overwrite the shipped one with a newer one during the installation.
