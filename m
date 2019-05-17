From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nss: 3.42.1 -> 3.44
Date: Fri, 17 May 2019 10:41:05 +0000
Message-ID: <61560.r238856128@nixpkgs.nixlore.dev>
In-Reply-To: <61560@nixpkgs.nixlore.dev>
References: <61560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61560#pullrequestreview-238856128
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me :+1:.

I basically did the same change a few minutes ago but then decided to check for prior PRs..

We might need this for the upcoming Firefox release (~Tuesday). So far the latest Firefox beta doesn't require it but according to the [NSS Release page](https://wiki.mozilla.org/NSS:Release_Versions#Past_Releases) NSS >=3.43 might be required.

The amount of rebuilds isn't that bad and we might have to pick that for master depending on the security issues the next firefox update fixes / reveals :disappointed:

Reviewed-by: andir <andir@users.noreply.github.com>
