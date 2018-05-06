From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-2.7.14: Fix #27177 and #25750
Date: Sun, 06 May 2018 15:12:50 +0000
Message-ID: <39555.c386886489@nixpkgs.nixlore.dev>
In-Reply-To: <39555@nixpkgs.nixlore.dev>
References: <39555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39555#issuecomment-386886489
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This apparently doesn't conflict with #40005 in any way (except trivial conflict in our patch list).  Neither issue from this PR seems to have a fix upstreamed to 2.7 yet.

With 2.7.15, I'm not sure about the risks, but perhaps it's safe enough to just merge to staging directly.
