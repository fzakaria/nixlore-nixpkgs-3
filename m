From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Upgrade bumblebee
Date: Mon, 10 Feb 2014 21:13:51 +0000
Message-ID: <1661.c34683050@nixpkgs.nixlore.dev>
In-Reply-To: <1661@nixpkgs.nixlore.dev>
References: <1661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1661#issuecomment-34683050
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A new PR would probably be nice.

I think the patch would just remove the modification of the group in the bumblebee package expression and add a 'bumblebee' group in the bumblebee nixos module. grep for extraGroups in nixpkgs/nixos/modules/ for examples.
