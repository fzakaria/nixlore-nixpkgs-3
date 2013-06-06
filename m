From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm updates
Date: Thu, 06 Jun 2013 14:04:08 +0000
Message-ID: <574.c19047064@nixpkgs.nixlore.dev>
In-Reply-To: <574@nixpkgs.nixlore.dev>
References: <574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574#issuecomment-19047064
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just gave this a try. On `x-updates` it works (lightdm 1.7 is currently executing), however all of the icons are broken. I believe that might be due to the `/var/cache/lightdm/dmrc` stuff you were mentioning.
