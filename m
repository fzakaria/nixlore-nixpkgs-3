From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No colour in alacritty when installed via `configuration.nix`
Date: Sat, 27 Jun 2020 21:07:24 +0000
Message-ID: <71300.c650628381@nixpkgs.nixlore.dev>
In-Reply-To: <71300@nixpkgs.nixlore.dev>
References: <71300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71300#issuecomment-650628381
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also on 20.03 but I'm still having this issue.

Edit: nvm, fixed it by unsetting my `TERMINFO_DIRS` env var which I had set in my shell config
