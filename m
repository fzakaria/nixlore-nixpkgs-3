From: "ierton" <ierton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wicd - dhclient interaction is broken
Date: Sun, 31 Mar 2013 09:13:29 +0000
Message-ID: <424.c15688956@nixpkgs.nixlore.dev>
In-Reply-To: <424@nixpkgs.nixlore.dev>
References: <424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424#issuecomment-15688956
X-GitHub-Login: ierton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, Thanks, varlib is really related to the issue. I've requested merge that should fix it without moving /var/lib/wicd back to mutable. See https://github.com/NixOS/nixpkgs/pull/429
