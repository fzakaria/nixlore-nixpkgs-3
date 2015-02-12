From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enable kernel configuration option FANOTIFY
Date: Thu, 12 Feb 2015 18:41:05 +0000
Message-ID: <6296.c74126556@nixpkgs.nixlore.dev>
In-Reply-To: <6296@nixpkgs.nixlore.dev>
References: <6296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6296#issuecomment-74126556
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it actually solves a few annoyances here and there. Often in tools beginning with _power-_.

> Note that MSR was already built as a module so we could also add it to boot.kernelModules.

Argh, you're right. `modprobe msr`, not `modprobe x86_msr` :neutral_face:

I've updated the PR.
