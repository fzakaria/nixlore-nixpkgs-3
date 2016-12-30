From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] releaseTools.debBuild: split checkinstall into separate phase
Date: Fri, 30 Dec 2016 22:12:08 +0000
Message-ID: <20767.c269828076@nixpkgs.nixlore.dev>
In-Reply-To: <20767@nixpkgs.nixlore.dev>
References: <20767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20767#issuecomment-269828076
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. Didn't understand there is a circular dependency between these PRs… The description looked like a single-direction dependency. And merging something into Nix will probably take some time…

I guess then reverting for now could be a reasonable thing to do…
