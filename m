From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 8
Date: Thu, 10 Nov 2016 02:31:54 +0000
Message-ID: <20274.c259586242@nixpkgs.nixlore.dev>
In-Reply-To: <20274@nixpkgs.nixlore.dev>
References: <20274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20274#issuecomment-259586242
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#705568 libvirt: privilege escalation

Debian considers CVE-2015-5160 a minor issue: https://security-tracker.debian.org/tracker/CVE-2015-5160

There were already patches on the qemu ML in 2011: https://www.redhat.com/archives/libvir-list/2011-November/msg00853.html. Not sure if it has been fixed in current versions, but there is no clear fix available.
