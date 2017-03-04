From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 24
Date: Sat, 04 Mar 2017 08:15:59 +0000
Message-ID: <23334.c284136465@nixpkgs.nixlore.dev>
In-Reply-To: <23334@nixpkgs.nixlore.dev>
References: <23334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23334#issuecomment-284136465
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**CVE-2017-2624** [future roundup]: fixed on master and 17.03 via 25c590f91.  On 16.03 we have older xorg-server branch, which seems also affected, most likely, but there's no official release for it.  For now I've left 16.03 unpatched; [it's considered](https://www.x41-dsec.de/lab/advisories/x41-2017-001-xorg/) a low-impact issue.
