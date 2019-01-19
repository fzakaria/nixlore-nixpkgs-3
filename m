From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ssh to nixos guest running in vmware fails on master
Date: Sat, 19 Jan 2019 11:57:42 +0000
Message-ID: <50943.c455773946@nixpkgs.nixlore.dev>
In-Reply-To: <50943@nixpkgs.nixlore.dev>
References: <50943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50943#issuecomment-455773946
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yesterday I fired up a new NixOS client on a vmware farm and built it against nixos master, with one minor change (modified the kernel to allow memory hotplug). I experienced no issues with ssh.
