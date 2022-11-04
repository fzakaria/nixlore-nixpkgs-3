From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cpufreq: Remove the alias to set the cpu frequency governor
Date: Fri, 04 Nov 2022 16:36:36 +0000
Message-ID: <53301.c1303852223@nixpkgs.nixlore.dev>
In-Reply-To: <53301@nixpkgs.nixlore.dev>
References: <53301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53301#issuecomment-1303852223
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why there is still a TODO says `This should be aliased to powerManagement.cpufreq.governor.` in the code if the alias is not a good idea?  Maybe we should delete the TODO?

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/tasks/cpu-freq.nix#L15
