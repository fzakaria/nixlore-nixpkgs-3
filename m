From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rabbit MQ management UI is not accessing when running with nixos 17.09 + docker 17.09
Date: Tue, 31 Oct 2017 11:47:40 +0000
Message-ID: <30289.c340738651@nixpkgs.nixlore.dev>
In-Reply-To: <30289@nixpkgs.nixlore.dev>
References: <30289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30289#issuecomment-340738651
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have learned that `sysctl -w net.ipv4.ip_forward=1` must be set. This might help to solve the issue. I will try this later today hopefully. And in general checking for warning with `docker system info` can give some hints.

ping @NeQuissimus .
