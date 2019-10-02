From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitlab: 12.1.6 -> 12.3.5, bundler: 1.17.2 -> 1.17.3
Date: Wed, 02 Oct 2019 15:27:26 +0000
Message-ID: <70216.c537546679@nixpkgs.nixlore.dev>
In-Reply-To: <70216@nixpkgs.nixlore.dev>
References: <70216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70216#issuecomment-537546679
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just pushed some minor changes:
- Added comments as suggested by @bgamari in https://github.com/NixOS/nixpkgs/pull/70216#discussion_r330315651
- Indentation fixes and removal of commented-out code in `gitlab-shell`
- Split the patch in `gitlab-shell` into go and ruby parts
- Rebased on master
