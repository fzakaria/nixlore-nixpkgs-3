From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati_unfree fails to compile with newer kernel versions
Date: Mon, 16 Jun 2014 08:04:41 +0000
Message-ID: <2912.c46150868@nixpkgs.nixlore.dev>
In-Reply-To: <2912@nixpkgs.nixlore.dev>
References: <2912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2912#issuecomment-46150868
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are common problems. AMD's proprietary drivers have problems compiling with newer kernels. On gentoo they have patches http://sources.gentoo.org/cgi-bin/viewvc.cgi/gentoo-x86/x11-drivers/ati-drivers/, and they have multiple versions working, probably even with 3.14. The build process is a terrible mess though, so it won't be straightforward to port.

Anyway, I'd think that the AMD work in kernel mostly only affects the free drivers.
