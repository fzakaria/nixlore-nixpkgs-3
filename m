From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager-l2tp: 1.2.4 -> 1.2.8
Date: Sun, 12 Nov 2017 14:14:33 +0000
Message-ID: <31506.c343740182@nixpkgs.nixlore.dev>
In-Reply-To: <31506@nixpkgs.nixlore.dev>
References: <31506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31506#issuecomment-343740182
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto I did check quickly but I missed that your PR was already upgrading that package, my bad.

It seems #31019 still needs to figure out some points regarding Strongswan service module.
Either I close this and we wait for your PR to reach completion, or we split the nm-l2tp update here and let your PR focus on Strongswan alone. I'm good with both scenarios.
