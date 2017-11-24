From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nixos/syncthing: change group from nogroup to syncthing
Date: Fri, 24 Nov 2017 02:07:00 +0000
Message-ID: <31990.c346723943@nixpkgs.nixlore.dev>
In-Reply-To: <31990@nixpkgs.nixlore.dev>
References: <31990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31990#issuecomment-346723943
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that `syncthing` group does not exist when `cfg.user != defaultUser`.
