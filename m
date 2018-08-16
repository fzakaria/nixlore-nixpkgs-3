From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: added groups kvm, render
Date: Thu, 16 Aug 2018 11:47:20 +0000
Message-ID: <45083.c413518446@nixpkgs.nixlore.dev>
In-Reply-To: <45083@nixpkgs.nixlore.dev>
References: <45083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45083#issuecomment-413518446
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume /dev/kvm will be then owned by the `kvm` group. Is it still possible after this change to use `kvm` without root?
