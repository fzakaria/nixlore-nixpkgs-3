From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: tiny cleanups
Date: Mon, 13 Feb 2017 10:13:14 +0000
Message-ID: <15560.c279344822@nixpkgs.nixlore.dev>
In-Reply-To: <15560@nixpkgs.nixlore.dev>
References: <15560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15560#issuecomment-279344822
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   Is there any consensus on what the user-facing solution should look like?
>   If not, should we close this?

I've been using this patch locally since I submitted the PR as it is the
only way (that I know of) to get name resolution working over VPN.

The recent NM also supports using systemd-resolved but I haven't looked
at that yet.

I'll gladly make changes to support whatever is the consensus as I think
it's an important feature.
