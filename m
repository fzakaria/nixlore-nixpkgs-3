From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot2: added quota, changed pop3 default
Date: Wed, 20 Sep 2017 06:10:42 +0000
Message-ID: <29364.c330754756@nixpkgs.nixlore.dev>
In-Reply-To: <29364@nixpkgs.nixlore.dev>
References: <29364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29364#issuecomment-330754756
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @qknight, this commit seems to break evaluation for me (error: value is null while a string was expected, at /home/rodney/ops/nixpkgs-release/lib/types.nix:222:23). It works when I revert. I haven't got time just now to look further, but here's my config: https://gist.github.com/rvl/b074a4d8d63f7fd35eb1a647d8fb8a90
