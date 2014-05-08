From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchurl: add code to clean changing stuff from patches
Date: Thu, 08 May 2014 12:09:43 +0000
Message-ID: <2570.c42542337@nixpkgs.nixlore.dev>
In-Reply-To: <2570@nixpkgs.nixlore.dev>
References: <2570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2570#issuecomment-42542337
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moreover, this auto-detection is IMHO very precise. (I'm more worried that the sed expressions will break at some obscure case, but that should "only" lead to mysterious failing of patch application.)
