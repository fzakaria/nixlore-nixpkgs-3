From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] enhanced-ctorrent: fix CVE-2009-1759
Date: Sat, 21 Apr 2018 20:16:07 +0000
Message-ID: <39311.c383326680@nixpkgs.nixlore.dev>
In-Reply-To: <39311@nixpkgs.nixlore.dev>
References: <39311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39311#issuecomment-383326680
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I searched for a bit. This is the right upstream. There do appear to be Debian patches, including one to fix a CVE which I don't think this tarball has. I've fixed the CVE with Debian's patches.
