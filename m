From: "jascase901" <jascase901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: impure path when trying to build opencv with cuda
Date: Thu, 19 Jan 2017 23:32:37 +0000
Message-ID: <21994.c273932387@nixpkgs.nixlore.dev>
In-Reply-To: <21994@nixpkgs.nixlore.dev>
References: <21994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21994#issuecomment-273932387
X-GitHub-Login: jascase901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to mention that I had to add this file
~/.nixpkgs/config.nix:
{ allowUnfree = true; }
