From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser broken on nixos-unstable
Date: Wed, 30 Aug 2017 03:55:15 +0000
Message-ID: <28214.c325872813@nixpkgs.nixlore.dev>
In-Reply-To: <28214@nixpkgs.nixlore.dev>
References: <28214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28214#issuecomment-325872813
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been getting the same issue for the past week or so, on the master branch, running the virtualbox package's VirtualBox binary. The QT packages are 5.9.1 now, updated from 5.9.0, but I'm failing to see how exactly the latter are interfering with the former. Are the binaries in these packages in need of wrappers to pin down the QT environment?
