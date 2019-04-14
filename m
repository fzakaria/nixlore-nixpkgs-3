From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia building failure for linux 5
Date: Sun, 14 Apr 2019 02:00:17 +0000
Message-ID: <57062.c482911723@nixpkgs.nixlore.dev>
In-Reply-To: <57062@nixpkgs.nixlore.dev>
References: <57062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57062#issuecomment-482911723
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing the `do_gettimeofday` error also in `19.03` when using `kernelPackages = pkgs.linuxPackages_latest;` (which pulls `nvidia-x11-415.27`).
