From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade Glibc to 2.18
Date: Mon, 02 Dec 2013 17:00:02 +0000
Message-ID: <1317.c29635748@nixpkgs.nixlore.dev>
In-Reply-To: <1317@nixpkgs.nixlore.dev>
References: <1317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1317#issuecomment-29635748
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, AFAIK all these CVEs also apply to 2.17. I've just fixed them in the glibc-2.18 branch (101f62ad33dc9eaab2d34880c5579c26912aab7e). Hopefully they apply cleanly to 2.17.

Yeah, I think small topic branches are better. Hydra can easily build them. The main reason for having a big stdenv-updates branch (combining updates to reduce the amount of change in master) is gone now that we have a stable branch.
