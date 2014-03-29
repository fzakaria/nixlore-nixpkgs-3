From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Proper separation between build and runtime outputs
Date: Sat, 29 Mar 2014 20:31:35 +0000
Message-ID: <2063.c39008016@nixpkgs.nixlore.dev>
In-Reply-To: <2063@nixpkgs.nixlore.dev>
References: <2063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2063#issuecomment-39008016
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, we talked about `autoreconfHook` but that doesn't work for this package, as it seems to need to run that script and not autoreconf.
