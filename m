From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl_1_0_2: mark as insecure; fixes #77503 (kinda)
Date: Sat, 22 Feb 2020 07:32:46 +0000
Message-ID: <80746.c589928613@nixpkgs.nixlore.dev>
In-Reply-To: <80746@nixpkgs.nixlore.dev>
References: <80746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80746#issuecomment-589928613
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, there's probably yet another way we can go.  There still are distros that will keep shipping 1.0.2 as the default for some time, so patching the worst probably won't be too difficult.  Given that not too many packages depend on it, the "risk" for us isn't too high either.  Still, I'm _personally_ not willing to invest significant time into it :-)

Example distros: Ubuntu 16.04, RHEL/CentOS 7.
