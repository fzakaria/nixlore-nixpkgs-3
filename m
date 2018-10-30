From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 50 (release-18.09)
Date: Tue, 30 Oct 2018 16:54:00 +0000
Message-ID: <49464.c434382712@nixpkgs.nixlore.dev>
In-Reply-To: <49464@nixpkgs.nixlore.dev>
References: <49464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49464#issuecomment-434382712
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Samba 4.7.10 already contains the patches for both CVE's:

https://www.samba.org/samba/security/CVE-2018-1057.html
https://www.samba.org/samba/security/CVE-2018-1050.html

> Additionally, Samba 4.7.6, 4.6.14 and 4.5.16 have been issued as
> security releases to correct the defect. Patches against older Samba
> versions are available at http://samba.org/samba/patches/. Samba
> vendors and administrators running affected versions are advised to
> upgrade or apply the patch as soon as possible.
