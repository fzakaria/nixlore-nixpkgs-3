From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: fix CVE-2014-0475 by upstream patches
Date: Mon, 04 Aug 2014 18:27:11 +0000
Message-ID: <3445.c51098049@nixpkgs.nixlore.dev>
In-Reply-To: <3445@nixpkgs.nixlore.dev>
References: <3445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3445#issuecomment-51098049
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This part of the change was connected to the fontconfig update (and /etc changes) that hasn't happened yet, as I had many similar problems with broken config. I didn't experience this one, presumably because lightdm sets env variables to explicit fonts.conf path.
