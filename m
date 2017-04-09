From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: include dylibs for darwin build
Date: Sun, 09 Apr 2017 06:45:50 +0000
Message-ID: <24637.c292767840@nixpkgs.nixlore.dev>
In-Reply-To: <24637@nixpkgs.nixlore.dev>
References: <24637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24637#issuecomment-292767840
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:sweat: Just found this! I've made many of the same changes in a working branch and it seems to work well. It also seems like a lot of packages that fail on Hydra are built on top of Fortran so hopefully this fixes that !
