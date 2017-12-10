From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-container destroy terminates before container is destroyed
Date: Sun, 10 Dec 2017 22:02:07 +0000
Message-ID: <32545.c350585218@nixpkgs.nixlore.dev>
In-Reply-To: <32545@nixpkgs.nixlore.dev>
References: <32545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32545#issuecomment-350585218
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've provided a PR for nixops that works around this issue by polling `machinectl show`: https://github.com/NixOS/nixops/pull/810/files
