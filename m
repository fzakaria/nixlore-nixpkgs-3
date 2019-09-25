From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] machinectl compliant NixOS installation
Date: Wed, 25 Sep 2019 08:23:14 +0000
Message-ID: <67232.c534910771@nixpkgs.nixlore.dev>
In-Reply-To: <67232@nixpkgs.nixlore.dev>
References: <67232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67232#issuecomment-534910771
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz what happens if you run this as `sudo systemd-nspawn -bD /var/lib/machines/nixos` ?  If this works then I'm happy merging this as is. As the bug that seems to be stopping us is an upstream systemd issue; not something that is inherently wrong with the image
