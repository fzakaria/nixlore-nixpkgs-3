From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 75: mcpp-2.7.2: 1 advisory
Date: Tue, 11 Feb 2020 16:13:45 +0000
Message-ID: <68571.c584714421@nixpkgs.nixlore.dev>
In-Reply-To: <68571@nixpkgs.nixlore.dev>
References: <68571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68571#issuecomment-584714421
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, the upstream doesn't seem too dead.  We do have a package already, with glibc as the only runtime dependency and it takes ~250 KB, and it will be < 100 if we split away docs.
