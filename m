From: "reinhardt" <reinhardt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Imperative containers broken on 18.03/nixos-unstable
Date: Thu, 02 Aug 2018 12:59:17 +0000
Message-ID: <40355.c409917285@nixpkgs.nixlore.dev>
In-Reply-To: <40355@nixpkgs.nixlore.dev>
References: <40355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40355#issuecomment-409917285
X-GitHub-Login: reinhardt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid I don't know about the internals, but containers do work for me as long as I stick with e.g. ```nixos-container update mycontainer``` instead of logging in and trying ```nixos-rebuild switch```.
