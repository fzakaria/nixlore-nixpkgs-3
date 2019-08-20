From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glusterfs: 4.0 -> 6.5
Date: Tue, 20 Aug 2019 13:27:27 +0000
Message-ID: <66736.c523014338@nixpkgs.nixlore.dev>
In-Reply-To: <66736@nixpkgs.nixlore.dev>
References: <66736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66736#issuecomment-523014338
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick googling tells that this incompatability has been introduced in with glusterfs v6. Qemu also had to fix it: https://patchwork.kernel.org/patch/10839611/
Is there a patch for Xen-4.8 to fix this?
