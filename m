From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocryptfs: 1.6.1 -> 1.7
Date: Mon, 15 Jul 2019 17:04:36 +0000
Message-ID: <64614.c511486123@nixpkgs.nixlore.dev>
In-Reply-To: <64614@nixpkgs.nixlore.dev>
References: <64614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64614#issuecomment-511486123
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cw789 I think the best way to deal with "on next update do xyz" type of comments is to put them on the `version` line. People are unlikely to read all comments in a file on every update, but its hard to miss the one one the `version` line. Even if the updater misses it, it will show up in the diff for the reviewer.

Doesn't matter in this case, since the patch will fail to apply on update anyway. Just general advice for the future.
