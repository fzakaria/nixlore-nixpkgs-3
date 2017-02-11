From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melpa: fixed hashes of frame-cmds, frame-fns and zoom-frm
Date: Sat, 11 Feb 2017 17:02:24 +0000
Message-ID: <22664.c279159772@nixpkgs.nixlore.dev>
In-Reply-To: <22664@nixpkgs.nixlore.dev>
References: <22664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22664#issuecomment-279159772
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that these packages do not have stable urls, so it might be the maintainer just pushed a new version ... In any case, I believe this package set is generated automatically, the problem should be fixed "by itself" the next time the package set is updated. Potentially we need to cherry-pick the melpa updates to release. cc @mdorman usually deals with that.
