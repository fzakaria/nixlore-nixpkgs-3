From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matomo: backport module fix (19.09)
Date: Mon, 18 Nov 2019 16:40:20 +0000
Message-ID: <73692.c555100346@nixpkgs.nixlore.dev>
In-Reply-To: <73692@nixpkgs.nixlore.dev>
References: <73692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73692#issuecomment-555100346
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I understand it; [@florianjacob and the Matomo people](https://github.com/matomo-org/matomo/issues/15087) figured out the change that broke it and it will be fixed upstream going forward. It's not in a release yet; but we know what to patch. We're planning on making time to work on that and the systemd changes in the next few days.
