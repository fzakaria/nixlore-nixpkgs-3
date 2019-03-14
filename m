From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apmplanner2: fix build
Date: Thu, 14 Mar 2019 17:11:15 +0000
Message-ID: <57650.c472968898@nixpkgs.nixlore.dev>
In-Reply-To: <57650@nixpkgs.nixlore.dev>
References: <57650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57650#issuecomment-472968898
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nixos.org/nixpkgs/manual/#ssec-qt-applications
You need to instead use `libsForQt59.callPackage` in the all-packages.nix

Upstream ticket suggests that this can be also fixed by simply applying this patch
https://github.com/Arne-W/apm_planner/commit/21c487a6b69ffed8f30cac32dd3238d978b67355.diff
