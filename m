From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stable upstream branch?
Date: Fri, 14 Jul 2017 14:12:53 +0000
Message-ID: <27385.c315369793@nixpkgs.nixlore.dev>
In-Reply-To: <27385@nixpkgs.nixlore.dev>
References: <27385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27385#issuecomment-315369793
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, stable branches are cut from master and they're dead-end.  The other way you suggest seems less flexible, e.g. I can't see how to well do changes that are specific to a stable branch.  For example, a CVE might be solved by update on master and by a patch on stable.
