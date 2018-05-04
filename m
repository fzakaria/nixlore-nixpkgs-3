From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] config.hardware.onlykey configuration option
Date: Fri, 04 May 2018 11:03:31 +0000
Message-ID: <33794.c386568515@nixpkgs.nixlore.dev>
In-Reply-To: <33794@nixpkgs.nixlore.dev>
References: <33794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33794#issuecomment-386568515
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It really should be in the docs that users should be part of the "plugdev" group if we want them to be able to access various USB devices. I have to create a rules for ledger nano s. We should also standardise across the different USB devices to use the "plugdev" group as the main group. Currently it's just a magic string that you have to know about by going through the nixpkgs source.
