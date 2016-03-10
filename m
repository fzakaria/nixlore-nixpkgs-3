From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for release-16.03 branch
Date: Thu, 10 Mar 2016 17:06:37 +0000
Message-ID: <13559.c194958906@nixpkgs.nixlore.dev>
In-Reply-To: <13559@nixpkgs.nixlore.dev>
References: <13559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13559#issuecomment-194958906
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By "fix" you mean to traverse lists as well? I don't plan that soonish. And in this particular case I do _not_ think we actually want to display the contents of the whole attrset with patch descriptions anyway. I'd go with the usual `mkDefault`, which I presume is the temporary fix you planned?
