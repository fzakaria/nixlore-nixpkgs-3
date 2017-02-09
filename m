From: "carlsverre" <carlsverre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase: 1.0.18 -> 20170209.17b641d
Date: Thu, 09 Feb 2017 23:06:42 +0000
Message-ID: <22600.c278804379@nixpkgs.nixlore.dev>
In-Reply-To: <22600@nixpkgs.nixlore.dev>
References: <22600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22600#issuecomment-278804379
X-GitHub-Login: carlsverre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NVM!  I was going off of the latest release version on their GH.  I just downloaded and verified that the version of keybase you get from https://prerelease.keybase.io/keybase_amd64.deb tracks master so I think this is a safe change.  Possibly we should switch to installing from their release deb although that can be another change.

IMO I am personally ok with running w/e keybase releases on their site - so I am ok with this replacing the package called keybase in nixpkgs.  If other people want to run the last "official" tagged release we can add a "keybase-stable" package.
