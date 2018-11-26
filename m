From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Increase nix-instantiate heap size in eval-release.sh
Date: Mon, 26 Nov 2018 17:58:08 +0000
Message-ID: <50990.r178422616@nixpkgs.nixlore.dev>
In-Reply-To: <50990@nixpkgs.nixlore.dev>
References: <50990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50990#pullrequestreview-178422616
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How I understand it setting a good heap size depends on the available memory of a machine. This makes it impossible to change if necessary.
