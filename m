From: "ceedubs" <ceedubs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.fingers: init at 1.0.1
Date: Wed, 29 Apr 2020 18:55:44 +0000
Message-ID: <85529.c621399067@nixpkgs.nixlore.dev>
In-Reply-To: <85529@nixpkgs.nixlore.dev>
References: <85529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85529#issuecomment-621399067
X-GitHub-Login: ceedubs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drewrisinger taking a look through https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/tmux-plugins/default.nix it looks like the tmux plugins generally don't have a `tmux-` prefix, so I _think_ that in its current form it's matching the convention.
