From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xserver: check that selected layout exists
Date: Fri, 10 Mar 2017 13:16:08 +0000
Message-ID: <23709.c285666359@nixpkgs.nixlore.dev>
In-Reply-To: <23709@nixpkgs.nixlore.dev>
References: <23709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23709#issuecomment-285666359
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would have used `builtins.pathExists` rather than `builtins.readDir` + `builtins.hasAttr` but it complained that it (pathExists?) "cannot refer to other paths".
