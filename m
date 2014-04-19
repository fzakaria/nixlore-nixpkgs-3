From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 improvements
Date: Sat, 19 Apr 2014 09:19:24 +0000
Message-ID: <247.c40864782@nixpkgs.nixlore.dev>
In-Reply-To: <247@nixpkgs.nixlore.dev>
References: <247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247#issuecomment-40864782
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I'm fairly sure that's because user-env doesn't regenerate the gtk icon cache (one from some random package gets typically in there instead). System env has a hard-coded hack to regenerate it.
