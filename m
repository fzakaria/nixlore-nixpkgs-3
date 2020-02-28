From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libvirt: 5.4.0 -> 6.1.0
Date: Fri, 28 Feb 2020 06:15:09 +0000
Message-ID: <81161.c592332092@nixpkgs.nixlore.dev>
In-Reply-To: <81161@nixpkgs.nixlore.dev>
References: <81161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81161#issuecomment-592332092
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer Are you suggesting having two libvirt/libvirt-python versions (5.4.0 and 6.0.0) in nixpkgs?

I'm not sure how this compatibility works, but as far as I understand, if libvirt daemon (presumably used via libvirt nixos module) is 6.0.0, nixops (that'll use libvirt-python with libvirt 5.4.0), won't be able to manage this libvirt daemon (which is 6.0.0).
