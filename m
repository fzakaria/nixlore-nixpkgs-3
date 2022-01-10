From: "rwenz3l" <rwenz3l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash vs bashInteractive not discoverable
Date: Mon, 10 Jan 2022 09:23:10 +0000
Message-ID: <59209.c1008680936@nixpkgs.nixlore.dev>
In-Reply-To: <59209@nixpkgs.nixlore.dev>
References: <59209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59209#issuecomment-1008680936
X-GitHub-Login: rwenz3l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

related: https://discourse.nixos.org/t/bind-command-not-found-when-running-bash/5610
I assumed a `nix-env -i bash` on macOS installs `bash` and `bash-interactive`, but it just installs `bash`? Not sure if it was always this way but yeah.. just need to make sure to install both and then everything works.
