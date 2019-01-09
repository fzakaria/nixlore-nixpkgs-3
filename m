From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exfat-nofuse: unbreak for 4.18 and 4.20
Date: Wed, 09 Jan 2019 12:01:16 +0000
Message-ID: <53696.c452672683@nixpkgs.nixlore.dev>
In-Reply-To: <53696@nixpkgs.nixlore.dev>
References: <53696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53696#issuecomment-452672683
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only the following fails:

linuxPackages-libre.exfat-nofuse linuxPackages_testing_bcachefs.exfat-nofuse linuxPackages_testing_hardened.exfat-nofuse

looks good to me!
