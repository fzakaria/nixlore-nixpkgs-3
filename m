From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: 1.7.0 -> 1.8.1
Date: Mon, 06 Apr 2020 15:56:09 +0000
Message-ID: <60826.c609880883@nixpkgs.nixlore.dev>
In-Reply-To: <60826@nixpkgs.nixlore.dev>
References: <60826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60826#issuecomment-609880883
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firefox75 (released tomorrow…) seems to require a newer libvpx. There has been a release of version 1.8.2 in the mean time. The build currently fails with our current libvpx version. I am trying to build (esr &non-esr) Firefox against 1.8.2 now...
