From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromecast doesn't work with NixOS firewall enabled
Date: Sat, 03 Nov 2018 16:41:50 +0000
Message-ID: <49630.c435602282@nixpkgs.nixlore.dev>
In-Reply-To: <49630@nixpkgs.nixlore.dev>
References: <49630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49630#issuecomment-435602282
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first step towards a solution will be to research and document which ports need to be open for chromecast to work.

Whether modules/services should open firewall ports in NixOS is an unresolved and controversial topic, see e.g. discussion in #19504. I personally prefer to control the firewall centrally in my NixOS config over multiple modules each doing "something'.
