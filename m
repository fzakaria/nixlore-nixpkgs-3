From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pharo-vm: Refactor to introduce new VMs
Date: Fri, 15 Jan 2016 08:56:01 +0000
Message-ID: <12388.c171905114@nixpkgs.nixlore.dev>
In-Reply-To: <12388@nixpkgs.nixlore.dev>
References: <12388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12388#issuecomment-171905114
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat indeed. Thanks for your review anyway. My only problem right now is that both `pharo-vm` and `pharo-vm5` have `.so` files with the same name in `./lib`. So, they can't be installed in parallel and this is very important they can.
