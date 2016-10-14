From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 4
Date: Fri, 14 Oct 2016 11:11:30 +0000
Message-ID: <19481.c253772540@nixpkgs.nixlore.dev>
In-Reply-To: <19481@nixpkgs.nixlore.dev>
References: <19481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19481#issuecomment-253772540
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last fix is Xen. I think the following needs to happen:
1. Drop support for xen_4_5_0 ... why do we even have that? Even on 16.09 if possible.
2. Rename xen_4_5_2 to just xen_4_5
3. Upgrade xen_4_5 to 4.5.5

It would also be good to packageXen 4.7 and maybe, 4.6 and remove 4.5 in unstable, see: https://wiki.xen.org/wiki/Xen_Project_Release_Features
