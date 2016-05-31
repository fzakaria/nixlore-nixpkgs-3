From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnulib is broken on darwin
Date: Tue, 31 May 2016 12:07:14 +0000
Message-ID: <15849.c222669306@nixpkgs.nixlore.dev>
In-Reply-To: <15849@nixpkgs.nixlore.dev>
References: <15849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15849#issuecomment-222669306
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would consider conditioning this `!isDarwin` instead of `isLinux`, but I have really little idea about other platforms; it's just that the old man seems abandoned in general.
