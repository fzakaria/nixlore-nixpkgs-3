From: "yawnt" <yawnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Losing audio on the host when VirtualBox is installed
Date: Sat, 21 May 2016 12:09:12 +0000
Message-ID: <15005.c220774318@nixpkgs.nixlore.dev>
In-Reply-To: <15005@nixpkgs.nixlore.dev>
References: <15005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15005#issuecomment-220774318
X-GitHub-Login: yawnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so basically if i understand correctly we should enable a specific ordering in here
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/virtualbox-host.nix#L53 ?
