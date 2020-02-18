From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql: 9.5.20 -> 9.5.21, 9.6.16 -> 9.6.17, 10.11 -> 10.12, 11.6 -> 11.7, 12.1 -> 12.2
Date: Tue, 18 Feb 2020 10:39:02 +0000
Message-ID: <80328.c587394863@nixpkgs.nixlore.dev>
In-Reply-To: <80328@nixpkgs.nixlore.dev>
References: <80328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80328#issuecomment-587394863
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC @grahamc has shown some graphs, but I can't find any URL now (except for [OfBorg](https://monitoring.nix.ci/d/000000002/ofborg?orgId=1)).  There's certainly no hard limit what's large &ndash; for me it's mainly intuitive estimate; the counts of rebuilds also aren't perfect in the sense that they don't easily translate into e.g. those "hours" of Hydra work.  It also depends on urgency of the change and its likelihood to break things &ndash; mass rebuilds sometimes get slowed down not just due to rebuilds but also due to mass breakages.
