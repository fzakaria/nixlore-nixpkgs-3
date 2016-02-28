From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 15.09 firefox.desktop doesn't exist in /run/current-system/sw/share/applications, hence no application link in KDE
Date: Sun, 28 Feb 2016 08:15:37 +0000
Message-ID: <13534.c189818367@nixpkgs.nixlore.dev>
In-Reply-To: <13534@nixpkgs.nixlore.dev>
References: <13534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13534#issuecomment-189818367
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is basically duplicate of #11588 for 15.09. On unstable/master this was solved by `wrapFirefox` renames #12299, but that's a relatively disruptive change to just pick into 15.09, I think.
