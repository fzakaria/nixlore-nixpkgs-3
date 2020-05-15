From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: 1.0.201 -> 1.0.207
Date: Fri, 15 May 2020 16:58:01 +0000
Message-ID: <87898.c629370814@nixpkgs.nixlore.dev>
In-Reply-To: <87898@nixpkgs.nixlore.dev>
References: <87898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87898#issuecomment-629370814
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing to note is that this comes with a new WYSIWYG editor, which is enabled by default, but for evaluation only. Finding the button to switch back to the regular old view wasn't the easiest to locate.

And it upgrades your database, so you can't run the older version, after you've run this one, against the same profile.
