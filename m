From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasmashell crashing on NixOS 17.09
Date: Thu, 05 Oct 2017 11:28:30 +0000
Message-ID: <30011.c334437416@nixpkgs.nixlore.dev>
In-Reply-To: <30011@nixpkgs.nixlore.dev>
References: <30011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30011#issuecomment-334437416
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is a known issue: you cannot have anything outdated in your user or system profile. In this case, I'm pretty sure it's `ark-16.12.3` which is causing you trouble, but it could be any Qt application. Generally, I recommend not to use `nix-env` on NixOS.
