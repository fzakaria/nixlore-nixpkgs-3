From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux 3.19.1 CVE
Date: Tue, 17 Mar 2015 20:34:19 +0000
Message-ID: <6847.c82585821@nixpkgs.nixlore.dev>
In-Reply-To: <6847@nixpkgs.nixlore.dev>
References: <6847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6847#issuecomment-82585821
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch for CVE-2015-1420, not yet upstream (from Sasha Levin):

http://marc.info/?l=linux-kernel&m=142247707318982&w=2

Patch for CVE-2015-1593, upstream in 3.19.1, 3.14.35, 3.18.9, and 3.19.1 (I think this one's fine):

torvalds/linux@4e7c22d447bb6d7e37bfe39ff658486ae78e8d77
