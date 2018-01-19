From: "erosennin" <erosennin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvirt: add qemu to PATH for libvirtd
Date: Fri, 19 Jan 2018 16:44:50 +0000
Message-ID: <34048.c359022592@nixpkgs.nixlore.dev>
In-Reply-To: <34048@nixpkgs.nixlore.dev>
References: <34048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34048#issuecomment-359022592
X-GitHub-Login: erosennin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about splitting `qemu-img` into a separate package then? It does not depend on QEMU and supports almost every virtual disk format in existence. There can be so many use cases where it can be useful without QEMU.
