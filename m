From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] google-chrome, treewide: fix patchelf usages to not crash constantly, patchelf as native
Date: Fri, 28 Sep 2018 16:51:47 +0000
Message-ID: <47444.c425498270@nixpkgs.nixlore.dev>
In-Reply-To: <47444@nixpkgs.nixlore.dev>
References: <47444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47444#issuecomment-425498270
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bah, I'll just drop the virtualbox fix -- although I do still move it to nativeBuildInputs since that's where it should be as long as it's anywhere.

Then we can use your PR to remove it and leave fixing it for another day (another PR) since it appears to be more involved than I originally thought :).
