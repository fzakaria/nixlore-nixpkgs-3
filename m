From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc10, gfortran10, gnat10: init at 10.1.0
Date: Fri, 08 May 2020 07:29:36 +0000
Message-ID: <87237.c625680411@nixpkgs.nixlore.dev>
In-Reply-To: <87237@nixpkgs.nixlore.dev>
References: <87237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87237#issuecomment-625680411
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More tests done:
- gfortran10 built on {aarch64,i686}-linux
- gnat10 built on x86_64-linux (on the other two linuxes it won't bootstrap; that part is unchanged from other gnat versions)
- compiled some packages with gcc10Stdenv on i686-linux
