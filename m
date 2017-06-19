From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux server exits when display-manager.service restarts
Date: Mon, 19 Jun 2017 23:16:44 +0000
Message-ID: <26687.c309599598@nixpkgs.nixlore.dev>
In-Reply-To: <26687@nixpkgs.nixlore.dev>
References: <26687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26687#issuecomment-309599598
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, it doesn't change a thing. Same for starting the process with `systemd-run`.
Maybe the session is terminated for some other reason.
