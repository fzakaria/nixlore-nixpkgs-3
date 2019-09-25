From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regressions due to patchelf: 0.9 -> 0.10
Date: Wed, 25 Sep 2019 08:23:02 +0000
Message-ID: <69213.c534910675@nixpkgs.nixlore.dev>
In-Reply-To: <69213@nixpkgs.nixlore.dev>
References: <69213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69213#issuecomment-534910675
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not aware of any such formalities.  First we should verify at least some of those known regressions (say, test `vscode`).  Then we might do a run in a separate Hydra jobset, but... I didn't discover this regression by looking at the staging-next jobset and it got to nixpkgs master.
