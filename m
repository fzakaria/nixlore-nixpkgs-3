From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] syncthing: Fix systemd service
Date: Sun, 03 Feb 2019 19:43:36 +0000
Message-ID: <52852.c460081736@nixpkgs.nixlore.dev>
In-Reply-To: <52852@nixpkgs.nixlore.dev>
References: <52852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52852#issuecomment-460081736
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Followed @Mic92's piece of advice and moved the systemd unit files to the `bin` output.
* Rebased to current master.
* Retested the service on my machine, it still works as intended.
