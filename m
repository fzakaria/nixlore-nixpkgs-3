From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.7.1 -> 1.7.8
Date: Sat, 30 Sep 2017 16:57:10 +0000
Message-ID: <29923.c333321406@nixpkgs.nixlore.dev>
In-Reply-To: <29923@nixpkgs.nixlore.dev>
References: <29923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29923#issuecomment-333321406
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker They changed some stuff with RBAC that I am unable to figure out. I believe it is mostly due to kubernetes/kubernetes#49638
I don't have much experience with K8s RBAC, so the fix may or may not be simple.
For the moment, 1.7.7 looks to work. 1.8.0 does not. I am not even sure if it is an issue with our tests or the module itself...
