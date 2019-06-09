From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: Fix build with pkgsMusl.
Date: Sun, 09 Jun 2019 14:20:58 +0000
Message-ID: <61574.c500215765@nixpkgs.nixlore.dev>
In-Reply-To: <61574@nixpkgs.nixlore.dev>
References: <61574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61574#issuecomment-500215765
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alternatively push the patch and autotools bits into a rebuild-avoiding optionalAttrs, but that's pretty ugly.

This avoided the rebuild for me nicely: b73f382f2.  EDIT: something is defining the list as empty by default; I don't know when this has started.
