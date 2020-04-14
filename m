From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mark failing to build packages in 20.03 as broken
Date: Tue, 14 Apr 2020 12:10:32 +0000
Message-ID: <83805.c613405709@nixpkgs.nixlore.dev>
In-Reply-To: <83805@nixpkgs.nixlore.dev>
References: <83805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83805#issuecomment-613405709
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd perhaps try `builtins.unsafeGetAttrPos` on the `meta` attribute or something similar, but even so it might not be 100%.
