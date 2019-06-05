From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim: 8.1.1234 -> 8.1.1467 [security]
Date: Wed, 05 Jun 2019 17:34:15 +0000
Message-ID: <62723.c499181553@nixpkgs.nixlore.dev>
In-Reply-To: <62723@nixpkgs.nixlore.dev>
References: <62723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62723#issuecomment-499181553
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI the patched VIM is already in staging: #62590 (r-ryantm automatically targets bumps against staging with >100 rebuilds).

If this patch is security relevant we could also cherry-pick the bump from staging to master, right?
