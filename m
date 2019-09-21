From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: switch default 9.6 -> 11
Date: Sat, 21 Sep 2019 07:37:11 +0000
Message-ID: <69194.c533776471@nixpkgs.nixlore.dev>
In-Reply-To: <69194@nixpkgs.nixlore.dev>
References: <69194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69194#issuecomment-533776471
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also note, existing tests don't cover this change, as those set pg version explicitly.
