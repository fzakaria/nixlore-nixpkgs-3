From: "voanhduy1512" <voanhduy1512@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfdyndns: fix broken build
Date: Fri, 20 Dec 2019 15:07:05 +0000
Message-ID: <75865.c567956320@nixpkgs.nixlore.dev>
In-Reply-To: <75865@nixpkgs.nixlore.dev>
References: <75865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75865#issuecomment-567956320
X-GitHub-Login: voanhduy1512
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change in `nixos/modules/services/misc/cfdyndns.nix` is not related but the old 5 minutes syntax is not validate and systemd reject it. But sure i can move it to another commit.
Also cfdyndns haven't release a new version. I just update it to latest git commit to make it be able to build successfully, so not sure if i should ping cfdyndns side to ask them release new version and update this PR or put commit hash in the commit message?
