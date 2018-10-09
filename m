From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slic3r-prusa3d: 1.40.1 -> 1.41.0
Date: Tue, 09 Oct 2018 15:19:50 +0000
Message-ID: <44077.c428234684@nixpkgs.nixlore.dev>
In-Reply-To: <44077@nixpkgs.nixlore.dev>
References: <44077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44077#issuecomment-428234684
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, looks good! The aarch64 support probably isn't so essential that you must spent much time on it if you don't want to.

> would advocate for merging this PR in the meantime, as 1.41.0 is the first version that supports the Prusa MMU 2.0.

The policy is to backport bug fixes and maybe additions, but not simply features. The reason for that is that every new feature has the potential to break something and the releases are supposed to be as stable as possible. You can however easily have a system based on the stable release and still install the latest version of some software from the unstable channel. [The wiki](https://nixos.wiki/wiki/FAQ#How_can_I_install_a_package_from_unstable_while_remaining_on_the_stable_channel.3F) has more info on that.
