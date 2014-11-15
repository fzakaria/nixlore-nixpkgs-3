From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] Improve printing experience and update related packages
Date: Sat, 15 Nov 2014 13:02:00 +0000
Message-ID: <4857.c63171550@nixpkgs.nixlore.dev>
In-Reply-To: <4857@nixpkgs.nixlore.dev>
References: <4857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4857#issuecomment-63171550
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm waiting for nix to download all things needed from Hydra, meanwhile I've tried and we can just revert https://github.com/abbradar/nixpkgs/commit/aa548af5a5e997b94df41b1da57232bd10b76612 and https://github.com/abbradar/nixpkgs/commit/f7ba33de561aac0beccd0eebb7a3a8499aab46eb if cups wouldn't work -- other packages build with old cups without problems.
