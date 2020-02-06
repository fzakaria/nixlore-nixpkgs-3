From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: gettext: refactor and split in multiple packages
Date: Thu, 06 Feb 2020 08:50:24 +0000
Message-ID: <79171.c582798298@nixpkgs.nixlore.dev>
In-Reply-To: <79171@nixpkgs.nixlore.dev>
References: <79171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79171#issuecomment-582798298
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar thanks for the review

I am so ashamed of the number of of typos I did let through…

I am rebuilding everything to test at the moment. I’ll push when I have checked that it builds properly.

I have also ported some modifications you suggested from `gettext-tools` to `gettext-runtime` (like drop trying to drop `CFLAGS=-D_FORTIFY_SOURCE=0` for darwin). hydra will let us know if this is a mistake. If necessary it will be easily to reintroduce.
