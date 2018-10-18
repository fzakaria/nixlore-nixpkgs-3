From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xfitter: runtime fixes
Date: Thu, 18 Oct 2018 18:24:40 +0000
Message-ID: <48675.rc226415949@nixpkgs.nixlore.dev>
In-Reply-To: <48675.rc226414932@nixpkgs.nixlore.dev>
References: <48675@nixpkgs.nixlore.dev> <48675.rc226414932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48675#discussion_r226415949
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/xfitter/undefined_behavior.patch b/pkgs/applications/science/physics/xfitter/undefined_behavior.patch
> @@ -1,5 +1,4 @@
>  diff --git a/DY/src/finterface.cc b/DY/src/finterface.cc
> -index 0405786..eb171d0 100644
>  --- a/DY/src/finterface.cc

Not yet. I'm working on preparing a version of this patch that would apply to upstream's master.
