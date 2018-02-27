From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: add the strongswan-swanctl service
Date: Tue, 27 Feb 2018 21:26:24 +0000
Message-ID: <27958.c369031693@nixpkgs.nixlore.dev>
In-Reply-To: <27958@nixpkgs.nixlore.dev>
References: <27958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27958#issuecomment-369031693
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bgamari thanks for trying this out! Last time I [discussed this PR on the mailinglist](https://groups.google.com/forum/#!searchin/nix-devel/strongswan%7Csort:date/nix-devel/77FrVXSyt-o/WtHA9IjTDwAJ) I got some complaints that this PR introduced to many new options. So I proposed I compromise: drop the 607 strongswan.conf NixOS options but keep the swanctl options. What's your view on this?
