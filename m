From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] time: 1.7 -> 1.8
Date: Fri, 10 Nov 2017 13:49:15 +0000
Message-ID: <31392.c343477947@nixpkgs.nixlore.dev>
In-Reply-To: <31392@nixpkgs.nixlore.dev>
References: <31392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31392#issuecomment-343477947
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yegortimoshenko you have interesting points here. I admin my first approach would have been to update `stdenv/generic/setup.sh` but this makes it too specialized for autotools based projects.

Nevertheless, it seems to me that this discussion could benefit from a broader audience than the one of this PR. Maybe a seperate PR that adds proper documentation for guidelines about autotools based projects?
