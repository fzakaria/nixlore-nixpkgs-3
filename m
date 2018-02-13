From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intel graphics performance degraded after upgrade to kernel 4.14
Date: Tue, 13 Feb 2018 11:40:47 +0000
Message-ID: <31999.c365242326@nixpkgs.nixlore.dev>
In-Reply-To: <31999@nixpkgs.nixlore.dev>
References: <31999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31999#issuecomment-365242326
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know, it seems stalled.  So we apply a revert of that commit for _our_ 4.14, as suggested in https://bugs.freedesktop.org/show_bug.cgi?id=103497#c11 ?  What do you think?
