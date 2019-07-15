From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: 67.0.4 -> 68.0, firefox-esr: 60.7.2esr -> 68.0esr, rust-cbindgen: 0.8.3 -> 0.8.7 (v2)
Date: Mon, 15 Jul 2019 07:46:23 +0000
Message-ID: <64742.c511303555@nixpkgs.nixlore.dev>
In-Reply-To: <64742@nixpkgs.nixlore.dev>
References: <64742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64742#issuecomment-511303555
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In any case, I added the nss commit 442fd85d to staging-next, and I hope it will be mergeable very fast.  In case we find some other regression in there, we can e.g. proceed with merging this PR directly to master anyway.
