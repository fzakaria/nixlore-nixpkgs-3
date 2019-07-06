From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zerotierone: Sandbox the systemd service
Date: Sat, 06 Jul 2019 15:14:22 +0000
Message-ID: <64384.c508933479@nixpkgs.nixlore.dev>
In-Reply-To: <64384@nixpkgs.nixlore.dev>
References: <64384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64384#issuecomment-508933479
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gazally are you aware of the `systemd.services.<name>.confinement` option in NixOS?  Maybe it is of intereset to sandbox it even more
