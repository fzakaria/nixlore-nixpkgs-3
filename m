From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix evaluation of release-20.03-aarch64 jobset
Date: Mon, 23 Mar 2020 20:25:09 +0000
Message-ID: <82886.c602836330@nixpkgs.nixlore.dev>
In-Reply-To: <82886@nixpkgs.nixlore.dev>
References: <82886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82886#issuecomment-602836330
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is a version of this PR for master on https://github.com/bennofs/nixpkgs/tree/fix-nixos-aarch64-eval-master. Note however that the situation for master is a little bit different, as we don't have split jobsets for `x86_64-linux` and `aarch64-linux` there. Thus, if this change is applied to master, `aarch64-linux` tests will become part of the `tested` job on `trunk-combined`.

I guess that means we'd need two PRs, with this one merged just for 20.03.
