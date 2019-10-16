From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /etc/sane.d/net.conf path collision
Date: Wed, 16 Oct 2019 19:38:41 +0000
Message-ID: <71236.c542859158@nixpkgs.nixlore.dev>
In-Reply-To: <71236@nixpkgs.nixlore.dev>
References: <71236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71236#issuecomment-542859158
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sane config is not written to /etc but only pointed at by the `$SANE_CONFIG_DIR` environment variable.
