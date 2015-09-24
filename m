From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make llvmPackages_3_7 the default?
Date: Thu, 24 Sep 2015 21:48:33 +0000
Message-ID: <10046.c143059503@nixpkgs.nixlore.dev>
In-Reply-To: <10046@nixpkgs.nixlore.dev>
References: <10046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10046#issuecomment-143059503
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, 10.x would have to be patched to compile with 3.7, but default doesn't determine what mesa uses. Typically the support needs to be tested per-package anyway, as things tend to break.
