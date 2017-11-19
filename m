From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd user services are not reloaded on nix-rebuild
Date: Sun, 19 Nov 2017 19:34:08 +0000
Message-ID: <29146.c345542995@nixpkgs.nixlore.dev>
In-Reply-To: <29146@nixpkgs.nixlore.dev>
References: <29146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29146#issuecomment-345542995
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We will probably have to call `systemctl --user daemon-reload` for every logged in user.
