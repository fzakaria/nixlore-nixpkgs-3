From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsStable: don't throw with incompatible kernels
Date: Thu, 26 Sep 2019 10:15:15 +0000
Message-ID: <69400.c535438071@nixpkgs.nixlore.dev>
In-Reply-To: <69400@nixpkgs.nixlore.dev>
References: <69400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69400#issuecomment-535438071
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so in my case the error came from libvirtd evaluating it while installing a linux_5_3 so in fact I think the warning was justified, I should just have enabled the unstable one or modified libvirtd to build without zfs (which may be a better long term solution, not everyone needs it with libvirtd).
