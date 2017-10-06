From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gogs: Non-NixOS installations need manual rewriting of git hooks on upgrade
Date: Fri, 06 Oct 2017 22:50:26 +0000
Message-ID: <30048.c334887982@nixpkgs.nixlore.dev>
In-Reply-To: <30048@nixpkgs.nixlore.dev>
References: <30048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30048#issuecomment-334887982
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a PR to gogs that adds the `gogs admin resync-hooks` subcommand: https://github.com/gogits/gogs/pull/4813
