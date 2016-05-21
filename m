From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fglrx compatible Xorg
Date: Sat, 21 May 2016 11:38:59 +0000
Message-ID: <15583.c220773160@nixpkgs.nixlore.dev>
In-Reply-To: <15583@nixpkgs.nixlore.dev>
References: <15583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15583#issuecomment-220773160
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But the fact that it's being partially generated isn't the problem I see. There are already two hunks IIRC in the file that are kept from being overridden by the auto-generator (e.g. the intel driver isn't possible to be generated anymore). The problem is that whenever an update of something happens, the code should have to be updated in two files instead of one (except for xserver).
