From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt510-qtbase: fix darwin build
Date: Sat, 20 Jan 2018 15:03:33 +0000
Message-ID: <33989.c359177562@nixpkgs.nixlore.dev>
In-Reply-To: <33989@nixpkgs.nixlore.dev>
References: <33989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33989#issuecomment-359177562
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I include the patch in my pr (ttuegel/qtbase@9836550)?

No, I already rebased onto a new branch. But as @LnL7 points out, this patch is already present in Qt 5.9 and was accidentally removed. Clearly my "one big patch from git diff" approach is not working. I'm going to go back to keeping individual patches in Nixpkgs Git and get rid of my repositories.
