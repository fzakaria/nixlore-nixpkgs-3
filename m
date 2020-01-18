From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/roundcube: security improvements
Date: Sat, 18 Jan 2020 15:15:38 +0000
Message-ID: <77532.c575907527@nixpkgs.nixlore.dev>
In-Reply-To: <77532@nixpkgs.nixlore.dev>
References: <77532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77532#issuecomment-575907527
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On freenode, I was advised to empty the table called `session`. This is implemented in the current version of the PR. Would you mind testing another time, @Ma27 ?
Users are logged out when `/var/lib/roundcube/des_key` is created, so you should remove this file beforehand.
