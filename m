From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix broken Gmane URLs
Date: Fri, 30 Nov 2018 20:23:28 +0000
Message-ID: <51260.c443328405@nixpkgs.nixlore.dev>
In-Reply-To: <51260@nixpkgs.nixlore.dev>
References: <51260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51260#issuecomment-443328405
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-prefetch-git` is a shell script, Nix does not know that the change is not significant.
