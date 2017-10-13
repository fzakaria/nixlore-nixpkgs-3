From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] plasma: 5.10.5 -> 5.11.1
Date: Fri, 13 Oct 2017 20:11:42 +0000
Message-ID: <30305.c336555621@nixpkgs.nixlore.dev>
In-Reply-To: <30305@nixpkgs.nixlore.dev>
References: <30305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30305#issuecomment-336555621
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also getting the crash with current mesa from master.

`master` has `mesa-17.1.10`, but `staging` has `mesa-17.2.2`.

If the crash is fixed with `mesa-17.2.2`, then we can just wait. Otherwise, we will need to file a bug report upstream with KDE.
