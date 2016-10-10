From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 0.28.2 -> 1.0.1
Date: Mon, 10 Oct 2016 10:56:06 +0000
Message-ID: <19064.c252586783@nixpkgs.nixlore.dev>
In-Reply-To: <19064@nixpkgs.nixlore.dev>
References: <19064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19064#issuecomment-252586783
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kevincox I run it with NixOps and VirtualBox (https://github.com/kamilchm/nix-mesos/blob/master/single-vm.nix) and simple commands works for me after applying this patch https://github.com/apache/mesos/commit/d25cafa30af94323fbd17dd220d7fdf7563e2f2a
Docker is fine even without it.
I'll be testing universal containerizer now.
