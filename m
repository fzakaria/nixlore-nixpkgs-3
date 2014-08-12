From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix & update hugin and enblend-enfuse
Date: Tue, 12 Aug 2014 19:22:36 +0000
Message-ID: <3251.c51963845@nixpkgs.nixlore.dev>
In-Reply-To: <3251@nixpkgs.nixlore.dev>
References: <3251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3251#issuecomment-51963845
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed with a few fixups df76cba. Thanks!

BTW, for more improvements, it might be more comfortable to wrap hugin in order to find the tools in its $PATH without `propagatedUserEnvPackages`. (especially when one runs it without installing into env)
