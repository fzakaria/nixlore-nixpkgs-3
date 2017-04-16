From: "praduca" <praduca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gparted reports incorrect partition schemes when zfs is present
Date: Sun, 16 Apr 2017 12:47:13 +0000
Message-ID: <24912.c294349950@nixpkgs.nixlore.dev>
In-Reply-To: <24912@nixpkgs.nixlore.dev>
References: <24912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24912#issuecomment-294349950
X-GitHub-Login: praduca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think some kind of upgrade occurred from 16.04 to 17.03, cause gparted reported correctly the same partitions. Actually, I noticed just before upgrading, that the version on unstable reported incorrectly, and the version on 16.04 stable reported the partitions correctly, so maybe some patch have already been aplied and this is the souce of the problem?
