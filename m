From: "rub-br" <rub-br@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig: build driver with kernelModuleMakeFlags
Date: Wed, 16 Dec 2026 11:24:59 +0000
Message-ID: <580470.c7768938582@nixpkgs.nixlore.dev>
In-Reply-To: <580470@nixpkgs.nixlore.dev>
References: <580470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580470#issuecomment-7768938582
X-GitHub-Login: rub-br
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why does the patch contain more hunks than this?
x
> Split the rest out in separate commits or remove?

Good point, it seems to be working without the other changes, so we can leave out the patch. 

I tried running `nixpkgs-review`, but my computer froze after 30 minutes.

I've tested it using the module for this commit `012db4a587ff39cec7750f72678b7978798ca36f` with `programs.sysdig.enable = true;` as well as running basic commands from the result, both `linuxPackages.sysdig` and `sysdig`
