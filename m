From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-timesyncd fails at step STATE_DIRECTORY on semi-clean install
Date: Tue, 16 Jul 2019 17:32:47 +0000
Message-ID: <64922.c511912659@nixpkgs.nixlore.dev>
In-Reply-To: <64922@nixpkgs.nixlore.dev>
References: <64922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64922#issuecomment-511912659
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any reason to NOT set the state version? If the Filesystem would be really stateless the problem should not be there. I initially added that check since I did not want to keep those lines in all activation scripts until the sun erupts. Seeing that a few people are running without a stateVersion set is surprising.
