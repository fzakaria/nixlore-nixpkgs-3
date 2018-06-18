From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS module renames break expected failure upon setting nonexistent options
Date: Mon, 18 Jun 2018 11:48:12 +0000
Message-ID: <36590.c398028068@nixpkgs.nixlore.dev>
In-Reply-To: <36590@nixpkgs.nixlore.dev>
References: <36590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36590#issuecomment-398028068
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should remove the virtualization one for 18.09, since it's just been encountered again and there doesn't seem to be anyone interested in fixing the bug itself. Other cases probably aren't as likely to be encountered by accident.
