From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `boot.initrd.network.ssh.enable` breaks initrd build
Date: Tue, 16 Aug 2016 21:38:08 +0000
Message-ID: <17767.c240247601@nixpkgs.nixlore.dev>
In-Reply-To: <17767@nixpkgs.nixlore.dev>
References: <17767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17767#issuecomment-240247601
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I _feel_ this is https://github.com/NixOS/nixpkgs/issues/17513. Try applying https://github.com/NixOS/nixpkgs/pull/17596/commits/68922e3f7407c5aecd8cc9cc3d22d753269b3f31 and see if it helps.
