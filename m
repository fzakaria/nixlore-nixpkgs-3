From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv unpacking: Preserve timestamps when copying files breaks zipfiles
Date: Sun, 31 Jan 2016 09:46:59 +0000
Message-ID: <12663.c177448524@nixpkgs.nixlore.dev>
In-Reply-To: <12663@nixpkgs.nixlore.dev>
References: <12663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12663#issuecomment-177448524
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to cause thousands of broken builds [on staging](http://hydra.nixos.org/eval/1237038), mainly because of python tests failing. @domenkozar: do you know what the tests are trying to achieve? Zipping up the build directory?
