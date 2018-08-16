From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: added groups kvm, render
Date: Thu, 16 Aug 2018 12:46:42 +0000
Message-ID: <45083.c413533303@nixpkgs.nixlore.dev>
In-Reply-To: <45083@nixpkgs.nixlore.dev>
References: <45083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45083#issuecomment-413533303
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92: On my system /dev/kvm is read- and writable for all with permissions crw-rw-rw- so it probably doesn't matter, which group owns /dev/kvm.

Otherwise I would be glad to install my nixos from a release-18.03 with this commit cherry picked. I just don't know, how to do it. Is the only way to provide a custom channel? (url with nixexprs.tgz and binary-cache-url files?)
