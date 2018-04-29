From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs is broken on kernel 4.16
Date: Sun, 29 Apr 2018 00:15:29 +0000
Message-ID: <39225.c385214456@nixpkgs.nixlore.dev>
In-Reply-To: <39225@nixpkgs.nixlore.dev>
References: <39225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39225#issuecomment-385214456
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus I don't think could happen with a kernel module because the vermagic wouldn't match and the kernel would refuse to load it.
