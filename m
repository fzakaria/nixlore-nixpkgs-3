From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate explicit setting of `phases = [...]`
Date: Mon, 26 Jul 2021 19:01:21 +0000
Message-ID: <28910.c886949670@nixpkgs.nixlore.dev>
In-Reply-To: <28910@nixpkgs.nixlore.dev>
References: <28910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28910#issuecomment-886949670
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Stunkymonkey I suggest you batch your changes into maybe 10-20 packages per PR. You can still have individual commits per package, but title the PR `treewide: remove phases` or similar.
