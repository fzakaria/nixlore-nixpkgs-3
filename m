From: "corpix" <corpix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidiaLegacy390 fails to build with linux_latest
Date: Mon, 22 Jul 2019 23:21:40 +0000
Message-ID: <65219.c513991058@nixpkgs.nixlore.dev>
In-Reply-To: <65219@nixpkgs.nixlore.dev>
References: <65219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65219#issuecomment-513991058
X-GitHub-Login: corpix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nek0 you could try [this adopted patch](https://gist.github.com/corpix/ce4399838d66de5ff00c73c5d5ba071b#file-0001-nvidialegacy390-fixed-build-on-5-2-kernel-patch) originally found on [gentoo forums](https://forums.gentoo.org/viewtopic-t-1099200-start-0.html) :)
