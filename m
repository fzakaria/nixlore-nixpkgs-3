From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] More trivial builderDefs translations
Date: Wed, 25 Nov 2015 12:27:45 +0000
Message-ID: <11248.c159592946@nixpkgs.nixlore.dev>
In-Reply-To: <11248@nixpkgs.nixlore.dev>
References: <11248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11248#issuecomment-159592946
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don't need to inherit from `xlibs` or `xorg`, as `callPackage` supplies those automatically. I'm testing a cleanup of that and will push it soon.
