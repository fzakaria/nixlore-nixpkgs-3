From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-vdagent: add systemd support
Date: Sun, 03 Sep 2017 14:10:16 +0000
Message-ID: <28922.c326807299@nixpkgs.nixlore.dev>
In-Reply-To: <28922@nixpkgs.nixlore.dev>
References: <28922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28922#issuecomment-326807299
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave it a better description, but honestly i forgot what it fixed for me, but i assume, as systemd-logind is used on nixos, that clipboard did not work before this additional dependency, as it was not able to get user session information.
