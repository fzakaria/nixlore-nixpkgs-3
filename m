From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Separate NixOS lib and nixpkgs lib
Date: Sun, 06 Nov 2016 16:21:45 +0000
Message-ID: <19153.c258691609@nixpkgs.nixlore.dev>
In-Reply-To: <19153@nixpkgs.nixlore.dev>
References: <19153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19153#issuecomment-258691609
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this change would have made sense when nixpkgs and NixOS were in separated repository.
I honestly do not recall why I chose nixpkgs lib over adding a new one to NixOS back then, probably because we were already heavily using nixpkgs/lib.
