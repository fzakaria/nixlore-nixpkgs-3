From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dockerPreloader: guard the entire implemetation with mkIf on image list
Date: Tue, 12 Feb 2019 07:49:11 +0000
Message-ID: <55589.c462652432@nixpkgs.nixlore.dev>
In-Reply-To: <55589@nixpkgs.nixlore.dev>
References: <55589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55589#issuecomment-462652432
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg test docker-preloader

@johanot yes, it's better to remove the systemd unit which is then useless.
