From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiofile: fix CVE-2015-7747
Date: Fri, 13 Nov 2015 07:35:46 +0000
Message-ID: <10829.c156354487@nixpkgs.nixlore.dev>
In-Reply-To: <10829@nixpkgs.nixlore.dev>
References: <10829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10829#issuecomment-156354487
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, I also don't understand why people make requests such as _file against a different branch_, especially for such simple changes. A cherry-pick (and push) is an easy thing to do for the pusher into any branch. (For example `curl https://github.com/NixOS/nixpkgs/pull/10829.patch | git am`.)
