From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable NetworkManager on the graphical, live installation image
Date: Thu, 23 Oct 2014 16:59:09 +0000
Message-ID: <3433.c60271486@nixpkgs.nixlore.dev>
In-Reply-To: <3433@nixpkgs.nixlore.dev>
References: <3433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3433#issuecomment-60271486
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman: I don't think it's a problem if the graphical iso enables only networkmanager. Even with NM running, I think `wpa_cli` might as well work, assuming we propagate it into `$PATH`, but anyway, people caring for **graphical** iso will prefer to click on the applet.
