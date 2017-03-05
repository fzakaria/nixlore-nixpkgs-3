From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add xpra display-manager
Date: Sun, 05 Mar 2017 11:00:37 +0000
Message-ID: <20904.c284220419@nixpkgs.nixlore.dev>
In-Reply-To: <20904@nixpkgs.nixlore.dev>
References: <20904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20904#issuecomment-284220419
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor but `XPRA_LOG_DIR ` should not be set in package, this is runtime variable that you can set in user profile or system wide with `environment.variables`. I will still check if I can make default point to home and override on xserver start.
