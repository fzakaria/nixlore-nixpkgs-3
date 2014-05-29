From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add openra, C&C RTS engine
Date: Thu, 29 May 2014 08:48:32 +0000
Message-ID: <2030.c44509647@nixpkgs.nixlore.dev>
In-Reply-To: <2030@nixpkgs.nixlore.dev>
References: <2030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2030#issuecomment-44509647
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you using non-NixOS? In that case setting LD_LIBRARY_PATH to mesa might not be good anyway, e.g. if the machine uses nvidia driver. In those cases it's best just to use the libGL of the host. AFAIK we don't handle libGL on other Linuxes yet.
