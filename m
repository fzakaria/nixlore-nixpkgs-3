From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Wed, 20 Feb 2019 21:04:37 +0000
Message-ID: <45670.c465753409@nixpkgs.nixlore.dev>
In-Reply-To: <45670@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#issuecomment-465753409
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After i added `Restart="on-failure";` to kubelet it works fine, @fpletz can you add auto restart on failure to kubelet, as this is what you usually want? We also have same on docker.
