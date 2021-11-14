From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libEGL.so.1: undefined reference to `wl_proxy_*`
Date: Sun, 14 Nov 2021 07:12:13 +0000
Message-ID: <16779.c968220179@nixpkgs.nixlore.dev>
In-Reply-To: <16779@nixpkgs.nixlore.dev>
References: <16779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16779#issuecomment-968220179
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm quite confident that it didn't solve the whole problem.  An approach like libcapsule might.  (see the last linked issue)
