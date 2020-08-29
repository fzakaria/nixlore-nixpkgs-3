From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add video recording to NixOS VM tests
Date: Sat, 29 Aug 2020 04:20:22 +0000
Message-ID: <41165.c683233962@nixpkgs.nixlore.dev>
In-Reply-To: <41165@nixpkgs.nixlore.dev>
References: <41165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41165#issuecomment-683233962
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased against current master with the Python test driver.

I'll move the encoder and QEMU video driver to a different repository soon (hopefully next week), but since we now (well, since quite a while already, but this PR is quite old) get to the store path contents of even failed derivation, having videos becomes more feasible.
