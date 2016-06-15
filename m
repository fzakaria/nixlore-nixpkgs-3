From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: enable OverlayFS
Date: Wed, 15 Jun 2016 08:26:06 +0000
Message-ID: <15886.c226121295@nixpkgs.nixlore.dev>
In-Reply-To: <15886@nixpkgs.nixlore.dev>
References: <15886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15886#issuecomment-226121295
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mount` syscall tells the kernel to use a certain filesystem type, and the kernel calls `modprobe` in userland to load it.
