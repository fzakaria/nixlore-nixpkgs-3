From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux 4.14 breakage tracking issue
Date: Thu, 30 Nov 2017 08:53:44 +0000
Message-ID: <31640.c348122723@nixpkgs.nixlore.dev>
In-Reply-To: <31640@nixpkgs.nixlore.dev>
References: <31640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31640#issuecomment-348122723
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, fixed up the build that way.  I'm not sure if anyone uses 304 on NixOS anymore, as `.settings` didn't (and still doesn't) link on x86_64-linux.
