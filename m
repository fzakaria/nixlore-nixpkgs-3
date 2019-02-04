From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] buildbot: fix CVE-2019-7313
Date: Mon, 04 Feb 2019 05:27:19 +0000
Message-ID: <55159.c460134996@nixpkgs.nixlore.dev>
In-Reply-To: <55159@nixpkgs.nixlore.dev>
References: <55159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55159#issuecomment-460134996
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like buildbot has never successfully built on x86_64-linux at release-18.09 [1]. I guess it's already as secure as it ever gets.

[1] https://hydra.nixos.org/job/nixos/release-18.09/nixpkgs.buildbot.x86_64-linux/all
