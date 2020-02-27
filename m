From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libvirt: 5.4.0 -> 6.1.0
Date: Thu, 27 Feb 2020 08:25:01 +0000
Message-ID: <81161.c591843673@nixpkgs.nixlore.dev>
In-Reply-To: <81161@nixpkgs.nixlore.dev>
References: <81161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81161#issuecomment-591843673
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I've added 5.9.0 for python2. Not sure if it's the correct thing to do though (how possible that there will be some incompatibilities between different libvirt and libvirt-python versions?).

@jonringer maybe I misunderstood and you suggest pinning both libvirt and libvirt-python to the latest version that supports python2?
