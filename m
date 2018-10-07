From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/munin: move from /var/run to /run
Date: Sun, 07 Oct 2018 10:59:56 +0000
Message-ID: <47775.c427644206@nixpkgs.nixlore.dev>
In-Reply-To: <47775@nixpkgs.nixlore.dev>
References: <47775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47775#issuecomment-427644206
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth I was not aware of problems with tmpfiles, thank you for that hint!

I'd still argue that moving this, and everything else as  in #47856, to `/run` makes sense as that directory is oficially deprecated by systemd, even if it does not produce an error message anymore.
