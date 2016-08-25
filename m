From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libreoffice build broken in master
Date: Thu, 25 Aug 2016 15:38:49 +0000
Message-ID: <17954.c242433375@nixpkgs.nixlore.dev>
In-Reply-To: <17954@nixpkgs.nixlore.dev>
References: <17954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17954#issuecomment-242433375
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me save you some googling: https://github.com/LibreOffice/core/blob/master/sw/qa/extras/uiwriter/uiwriter.cxx#L3400

And here's the bugzilla if you're curious: https://bugs.documentfoundation.org/show_bug.cgi?id=77014

Personally, I'm pinning an older version anyhow :D
