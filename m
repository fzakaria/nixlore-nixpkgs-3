From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_Reverting_the_Chromium_version_bump_as_pepper_f?= =?utf-8?q?ails_to_build_for_me_:=E2=80=A6?=
Date: Tue, 22 Sep 2015 01:54:37 +0000
Message-ID: <9979.c142157799@nixpkgs.nixlore.dev>
In-Reply-To: <9979@nixpkgs.nixlore.dev>
References: <9979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9979#issuecomment-142157799
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra the build failed twice here for me.
I have nixpkgs.config.chromium.enablePepperFlash = true; in configuration.nix and the default is false.
If hydra is using the default then it won't be building pepper and of course should not fail.
I will try again to build the new version but it takes quite a long time to build.
