From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for release-15.09
Date: Thu, 03 Sep 2015 07:47:09 +0000
Message-ID: <9471.c137366063@nixpkgs.nixlore.dev>
In-Reply-To: <9471@nixpkgs.nixlore.dev>
References: <9471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9471#issuecomment-137366063
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken NixOS tests:
- [ ] blivet http://hydra.nixos.org/eval/1219538#tabs-still-fail /cc @aszlig 
- [ ] virtualbox http://hydra.nixos.org/build/25474534 /cc @aszlig 
- [x] docker http://hydra.nixos.org/build/25475445 /cc @offlinehacker 
- [x] etcd http://hydra.nixos.org/build/25466795 /cc @offlinehacker 
- [x] caadvisor http://hydra.nixos.org/build/25474355 /cc @offlinehacker 
- [ ] ec2-nixops http://hydra.nixos.org/build/25480840 /cc @copumpkin 
- [x] fleet http://hydra.nixos.org/build/25479202 /cc @offlinehacker 
- [ ] quake3 http://hydra.nixos.org/build/25478604 /cc @edolstra
