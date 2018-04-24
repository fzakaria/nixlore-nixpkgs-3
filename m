From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matterbridge module: add configPath option as a workaround, waiting for nix encryption
Date: Tue, 24 Apr 2018 23:49:30 +0000
Message-ID: <39455.c384115486@nixpkgs.nixlore.dev>
In-Reply-To: <39455@nixpkgs.nixlore.dev>
References: <39455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39455#issuecomment-384115486
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For easy review, the diff is unexpectedly big due to my removing a useless mkMerge, which reduces indentation and generates a diff. The only real changes in the `config` section are the removal of the useless `mkMerge`, and the replacement of `mkIf` with `optional` in the users/groups definition.
