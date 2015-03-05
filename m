From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking version on the channel
Date: Thu, 05 Mar 2015 15:38:03 +0000
Message-ID: <3609.c77385757@nixpkgs.nixlore.dev>
In-Reply-To: <3609@nixpkgs.nixlore.dev>
References: <3609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3609#issuecomment-77385757
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti, my view: other than those differing assumptions (and resulting UI differences), I see no difference between tags and branches. Git docs claim that git pull won't update existing tags unless forced (man git-tag, section on re-tagging):

> However, Git does not (and it should not) change tags behind users back. So if somebody already got the old tag, doing a git pull on your tree shouldn’t just make them overwrite the old one.
