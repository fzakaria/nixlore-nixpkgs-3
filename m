From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati_unfree: doesn't work with some display managers
Date: Tue, 03 Jan 2017 10:47:18 +0000
Message-ID: <15988.c270089158@nixpkgs.nixlore.dev>
In-Reply-To: <15988@nixpkgs.nixlore.dev>
References: <15988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15988#issuecomment-270089158
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @domenkozar, this was exactly my problem. I'm now using ati_unfree with `lightdm` successfully. In the meantime, could we perhaps just throw an exception if someone tries to build a `configuration.nix` with `ati_unfree` and KDM or GDM?
