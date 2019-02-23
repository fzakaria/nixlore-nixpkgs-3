From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos: make time-sync.target block until initial adjustment with all NTP daemons
Date: Sat, 23 Feb 2019 15:35:01 +0000
Message-ID: <51338.c466662162@nixpkgs.nixlore.dev>
In-Reply-To: <51338@nixpkgs.nixlore.dev>
References: <51338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51338#issuecomment-466662162
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: I am trying to get this into 19.03 (since it is basically essential for reliable use of Ceph and CockroachDB, two modules we will be shipping) and have made a number of bugfixes to the Chrony module, as well as the CockroachDB tests, which I am using to battletest the NTP daemons.
