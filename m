From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Tue, 02 Feb 2016 02:11:09 +0000
Message-ID: <7701.c178313250@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-178313250
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I also just discovered that multiple-outputs completely breaks my nix-serve setup.

EDIT: Just missing the bzip2 binary, should be a simple fix.
