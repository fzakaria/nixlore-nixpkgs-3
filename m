From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: 2.27.1 -> 2.28
Date: Fri, 13 May 2016 09:16:17 +0000
Message-ID: <15048.c218992645@nixpkgs.nixlore.dev>
In-Reply-To: <15048@nixpkgs.nixlore.dev>
References: <15048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15048#issuecomment-218992645
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I haven't noticed you switched to sha512. That seems unfortunate, for such a core package, at this point. I fear it will cause evaluation errors for many people. Now it's in master. Changing hash type is always a mass rebuild, unfortunately.
