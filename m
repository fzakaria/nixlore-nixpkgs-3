From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: update 2.10.2 -> 2.11.1
Date: Sat, 18 Oct 2014 15:50:15 +0000
Message-ID: <4410.c59619271@nixpkgs.nixlore.dev>
In-Reply-To: <4410@nixpkgs.nixlore.dev>
References: <4410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4410#issuecomment-59619271
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, Oct 18, 2014 at 5:30 PM, Vladimír Čunát notifications@github.com
wrote:

> BTW, you added the font in a wrong place (to get the effect I meant), but
> I'll fix that easily. The problem is that all standard config is dropped if
> it finds a mistake on any place, and you only have that configure-time list
> of font dirs (according to configure help).
>
> The --default-fonts in configure just adds <dir> to the auto generated
> conf, which gets replaced by the make-conf xsl.
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/4410#issuecomment-59618556.

##

www.debian.org - The Universal Operating System
