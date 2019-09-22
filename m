From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-timesyncd.service fails during 19.03 -> 19.09 upgrade
Date: Sun, 22 Sep 2019 20:41:33 +0000
Message-ID: <69258.c533916827@nixpkgs.nixlore.dev>
In-Reply-To: <69258@nixpkgs.nixlore.dev>
References: <69258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69258#issuecomment-533916827
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And setting `system.stateVersion` to 19.03 did fix it.
