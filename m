From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adopt "clear linux" patches?
Date: Thu, 13 Feb 2020 07:47:11 +0000
Message-ID: <63708.c585595391@nixpkgs.nixlore.dev>
In-Reply-To: <63708@nixpkgs.nixlore.dev>
References: <63708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63708#issuecomment-585595391
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, LTO should break only a relatively small fraction of packages, and it's an option (in principle) suitable for enabling by default.  I already posted [this SUSE link](https://hubicka.blogspot.com/2019/05/gcc-9-link-time-and-inter-procedural.html); I expect we'd be able to piggy-back on their work on fixing some of the breakages, too.
