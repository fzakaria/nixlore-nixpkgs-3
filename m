From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: 2.27.1 -> 2.28
Date: Fri, 13 May 2016 09:25:17 +0000
Message-ID: <15048.c218994605@nixpkgs.nixlore.dev>
In-Reply-To: <15048@nixpkgs.nixlore.dev>
References: <15048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15048#issuecomment-218994605
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general I think it would be nice if at least the nix package could be evaluated (and built, including its closure) by relatively old Nix versions. The way we abort actually seems to go contrary to that.
