From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rabbit MQ management UI is not accessing when running with nixos 17.09 + docker 17.09
Date: Sun, 29 Oct 2017 18:05:40 +0000
Message-ID: <30289.c340281650@nixpkgs.nixlore.dev>
In-Reply-To: <30289@nixpkgs.nixlore.dev>
References: <30289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30289#issuecomment-340281650
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe somebody could elaborate on possible direction such that I can try to dig dipper myself? In the end of the day problem is caused by the combination of a new feature in docker 17.09 (that `rabbitmq:3.6-management` image is utilizing) and new features of NixOS 17.09. @NeQuissimus mentioned iptables, @Mic92 maybe you can also recommend somethings to narrow the direction a bit?
