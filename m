From: "chasevasic" <chasevasic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox cannot access OpenGL with Nvidia Drivers as Normal User
Date: Tue, 04 Dec 2018 11:47:40 +0000
Message-ID: <22760.c444072845@nixpkgs.nixlore.dev>
In-Reply-To: <22760@nixpkgs.nixlore.dev>
References: <22760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22760#issuecomment-444072845
X-GitHub-Login: chasevasic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is affecting me as wel on 18.09 with an nvidia card. I don't think it's actually related to the specific video drivers. I tried the VBoxTestOGL and got a success too. It's kind of a nightmare trying to hunt down what's happening with strace.
