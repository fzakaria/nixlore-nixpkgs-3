From: "smatting" <smatting@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hydra service fails to start on nixos-18.03
Date: Mon, 26 Mar 2018 11:20:56 +0000
Message-ID: <37848.c376132434@nixpkgs.nixlore.dev>
In-Reply-To: <37848@nixpkgs.nixlore.dev>
References: <37848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37848#issuecomment-376132434
X-GitHub-Login: smatting
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seemed to have run `hydra-server` as root on that machine before, which caused `/var/lib/hydra/www/session_data` to be owned by root, creating the issue.
