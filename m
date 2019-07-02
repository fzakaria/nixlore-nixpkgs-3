From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Additional vim plugin names
Date: Tue, 02 Jul 2019 03:07:08 +0000
Message-ID: <64085.c507499923@nixpkgs.nixlore.dev>
In-Reply-To: <64085@nixpkgs.nixlore.dev>
References: <64085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64085#issuecomment-507499923
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks but the history is a mess, please see how similar PRs did it. When adding a plugin, the commit should be `vimPlugins.<name>: init at X.Y` so that nixos' bot can pickup some of the changes.
