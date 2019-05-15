From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iputils: 20190324 -> 20190515
Date: Wed, 15 May 2019 21:48:19 +0000
Message-ID: <61555.c492836293@nixpkgs.nixlore.dev>
In-Reply-To: <61555@nixpkgs.nixlore.dev>
References: <61555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61555#issuecomment-492836293
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1:.  I started setting `-DNO_SETCAP_OR_SUID=true` to be clear since those won't work in our sandbox anyway, but since they don't cause problems when we don't set that flag it's good as-is too :).  Thanks for the patch!  LGTM.
