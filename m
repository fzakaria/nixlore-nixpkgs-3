From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Warn on deprecated /var/run in shell paths
Date: Sun, 05 May 2019 17:37:33 +0000
Message-ID: <60996.c489447162@nixpkgs.nixlore.dev>
In-Reply-To: <60996@nixpkgs.nixlore.dev>
References: <60996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60996#issuecomment-489447162
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for this PR. I wasn't aware of this problem. I can indeed imagine that people will be locked out. Just to be sure: this will not happen to `ssh` sessions and the like? If it does impact ssh sessions, would it make sense to always try to rewrite the path?
