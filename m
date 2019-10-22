From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-channel --update && nix-env -u` caused one package to be replaced with another identically named one
Date: Tue, 22 Oct 2019 15:20:05 +0000
Message-ID: <71682.c545014595@nixpkgs.nixlore.dev>
In-Reply-To: <71682@nixpkgs.nixlore.dev>
References: <71682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71682#issuecomment-545014595
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-env --upgrade` simply looks for packages with the same name unfortunately.
