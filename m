From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Staging next
Date: Sat, 08 Jun 2019 13:45:57 +0000
Message-ID: <62209.c500125425@nixpkgs.nixlore.dev>
In-Reply-To: <62209@nixpkgs.nixlore.dev>
References: <62209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62209#issuecomment-500125425
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually I follow nixpkgs by the day and it doesn't seem like there were any kernel updates yesterday. So after rebuilding the system and rebooting the problems started to occur so I found the PRs that had mass rebuilds and tried reverting them 1 by 1. Currently my local nixpkgs is d09e670a850ee2583143aeffc280c104323ba5c0 with reverted commits including linux `5.1[.x]` and this PR.

Off of 635e3b1e6fd73e2dca50db9b0002be84bce68f14 everything seems to work fine (disabled the nvidia gpu).
