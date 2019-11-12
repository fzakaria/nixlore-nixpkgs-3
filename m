From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yara: 3.10.0 -> 3.11.0, fix build
Date: Tue, 12 Nov 2019 12:32:05 +0000
Message-ID: <73164.c552874031@nixpkgs.nixlore.dev>
In-Reply-To: <73164@nixpkgs.nixlore.dev>
References: <73164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73164#issuecomment-552874031
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you so much!

Ooh, it looks like some magic happened and upstream acted pretty quick
* https://github.com/VirusTotal/yara/commit/04df811fa61fa54390b274bfcf56d7403c184404

Perhaps you could try the above patch and see if it makes https://github.com/worldofpeace/nixpkgs/commit/7d0dd7b779993c780ae9723bcc601f56e32e4968 unneeded.
