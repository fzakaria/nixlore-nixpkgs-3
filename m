From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update all supported postgresql versions (Fixes CVE-2018-16850)
Date: Thu, 08 Nov 2018 17:08:25 +0000
Message-ID: <49906.c437079834@nixpkgs.nixlore.dev>
In-Reply-To: <49906@nixpkgs.nixlore.dev>
References: <49906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49906#issuecomment-437079834
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, sure, it is quite standard to do on when updating postgresql with extensions.

While reading the update recommendations on the release note, I just told myself that when ported to `release-18.09`, users might end runing a `nixos-rebuild switch --upgrade` or equivalent and miss it. But there is nothing new under the sun here, it happened already and will happen again !

This was just a remark, and I’ll probably drop a discourse comment about that.
