From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jekyll does not include redcarpet
Date: Tue, 11 Oct 2022 09:00:25 +0000
Message-ID: <20617.c1274351257@nixpkgs.nixlore.dev>
In-Reply-To: <20617@nixpkgs.nixlore.dev>
References: <20617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20617#issuecomment-1274351257
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue still exists on current nixos-unstable (37bd39839acf99c5b738319f42478296f827f274). It is also present when setting `withOptionalDependencies`.

The reason it is not more often a problem is that the default markdown processor, kramdown, is included. redcarpet also seems in common use though.
