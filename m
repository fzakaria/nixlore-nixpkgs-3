From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenJDK cannot be installed because of strange file collision
Date: Fri, 17 Jan 2014 11:43:55 +0000
Message-ID: <1535.c32599363@nixpkgs.nixlore.dev>
In-Reply-To: <1535@nixpkgs.nixlore.dev>
References: <1535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1535#issuecomment-32599363
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I haven't figured out in these cases: why installing `openjdk.out` attempts to install both `.out` and `.jre`.
