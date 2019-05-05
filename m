From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runc: 1.0.0-rc7 -> 1.0.0-rc8
Date: Sun, 05 May 2019 07:18:26 +0000
Message-ID: <60466.c489398382@nixpkgs.nixlore.dev>
In-Reply-To: <60466@nixpkgs.nixlore.dev>
References: <60466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60466#issuecomment-489398382
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once tests are green, I merge it and backport it to 19.03. However, `runc` on 18.09 is still on `rc5` and I feel scared to introduce too much changes (`rc6` is not a minor release...) on this branch.... so i don't plan to backport it to 18.09.
