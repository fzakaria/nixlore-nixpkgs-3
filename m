From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: update monero to v0.14.0.2
Date: Wed, 20 Mar 2019 03:23:25 +0000
Message-ID: <57247.c474669592@nixpkgs.nixlore.dev>
In-Reply-To: <57247@nixpkgs.nixlore.dev>
References: <57247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57247#issuecomment-474669592
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd keep the monerod commit separate as "monero: 0.13.0.4 -> 0.13.0.2" and squash the two monero-gui commits into one "monero-gui: 0.13.0.4 -> 0.14.0.0".
