From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Xorg: apply patch to fix X crashes
Date: Fri, 04 Sep 2015 15:45:13 +0000
Message-ID: <9658.c137772572@nixpkgs.nixlore.dev>
In-Reply-To: <9658@nixpkgs.nixlore.dev>
References: <9658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9658#issuecomment-137772572
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This only changes `xorgserver` which should cause almost no rebuilds (just some drivers a VNC stuff IIRC).
