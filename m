From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: apply systemd-stable 242 backports
Date: Sun, 30 Jun 2019 12:06:29 +0000
Message-ID: <63784.c507030845@nixpkgs.nixlore.dev>
In-Reply-To: <63784@nixpkgs.nixlore.dev>
References: <63784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63784#issuecomment-507030845
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then we should probably add tests for that?

I'll add those tests in a subsequent PR adding the wireguard-related networkd options: https://github.com/NinjaTrappeur/nixpkgs/commit/f46b528fe5ce6e49d2f158a285c82272977eb857#diff-18749bc468ae39fb421058284e39fc32R1

This PR fixes the test previously linked. (it's actually been running on my router for a couple of days.)
