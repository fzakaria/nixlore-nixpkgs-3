From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speedcrunch: 0.12-unstable-2024-12-02 -> 1.2.0
Date: Fri, 18 Dec 2026 11:38:59 +0000
Message-ID: <603014.c7839254752@nixpkgs.nixlore.dev>
In-Reply-To: <603014@nixpkgs.nixlore.dev>
References: <603014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603014#issuecomment-7839254752
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218113859.MWjQP0GVn5w3Ef3uDdXnrHYmJocf1kO_fUZdZt_ic_k@z>

Thanks for your contribution @RSKA3 and welcome to the project!

> I've dropped the Qt 6 patch, as upstream now includes the fixes.

Please delete `pkgs/by-name/sp/speedcrunch/01-fix-qt6-build.patch` as well.

Otherwise, your changes look good to me.
