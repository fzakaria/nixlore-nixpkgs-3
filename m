From: "ahmedtd" <ahmedtd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: Fail loudly when misused
Date: Sun, 30 Jul 2017 21:22:42 +0000
Message-ID: <24944.c318930676@nixpkgs.nixlore.dev>
In-Reply-To: <24944@nixpkgs.nixlore.dev>
References: <24944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24944#issuecomment-318930676
X-GitHub-Login: ahmedtd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, the patch is rebased on staging and the check has been broken out into its own function, `assertExecutable`.

`nox` is broken right now, but I built a few packages that use `makeWrapper` and they seem to be fine.
