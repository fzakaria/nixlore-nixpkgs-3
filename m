From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AArch64 for 18.03
Date: Mon, 05 Mar 2018 19:10:24 +0000
Message-ID: <33745.c370528946@nixpkgs.nixlore.dev>
In-Reply-To: <33745@nixpkgs.nixlore.dev>
References: <33745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33745#issuecomment-370528946
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I wonder about the approach to 18.03 &ndash; two options:
 1. share with `x86_64-linux`, i.e. common pair of jobsets and channels for both; or
 2. split like we do with `x86_64-darwin`, i.e. separate jobsets and separate channels.
