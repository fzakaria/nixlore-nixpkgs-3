From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix python stub paths
Date: Tue, 16 Jul 2019 12:08:05 +0000
Message-ID: <53988.c511788507@nixpkgs.nixlore.dev>
In-Reply-To: <53988@nixpkgs.nixlore.dev>
References: <53988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53988#issuecomment-511788507
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NinjaTrappeur I encountered problems with this patch and Python 2 as part of https://github.com/NixOS/nixpkgs/pull/64716 and partially reverted the fix (we now use PATH for finding Python to run). Strangely this didn't break anything, tests run fine and packages build. Can you check out https://github.com/NixOS/nixpkgs/pull/64716/commits/9ed16da4f151fe5086348524c5a7d83e73930aed? What do I miss?
