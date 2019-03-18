From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: update monero to v0.14.0.2
Date: Mon, 18 Mar 2019 00:02:25 +0000
Message-ID: <57247.c473729311@nixpkgs.nixlore.dev>
In-Reply-To: <57247@nixpkgs.nixlore.dev>
References: <57247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57247#issuecomment-473729311
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, monero-gui requires qt>5.9 but the readme doesn't give an upper bound, so it's possibile 5.12 made some breaking change or regression. However downgrading should work: this makes me think there is something else wrong on the nixpkgs side.
