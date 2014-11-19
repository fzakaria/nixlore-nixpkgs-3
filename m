From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane: fix multifunctional devices rights conflict with cups
Date: Wed, 19 Nov 2014 16:22:18 +0000
Message-ID: <5036.c63666741@nixpkgs.nixlore.dev>
In-Reply-To: <5036@nixpkgs.nixlore.dev>
References: <5036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5036#issuecomment-63666741
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`50-udev-default.rules`. It sets `lp` as an owner group for all USB printers.
