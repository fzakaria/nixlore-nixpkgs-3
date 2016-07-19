From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gd: cherry-pick a temporary patch for darwin
Date: Tue, 19 Jul 2016 19:52:06 +0000
Message-ID: <17083.c233745847@nixpkgs.nixlore.dev>
In-Reply-To: <17083@nixpkgs.nixlore.dev>
References: <17083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17083#issuecomment-233745847
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In future, with this sort of "temporary patch" situation, I'd add a note in a comment saying "this can go away after [insert condition here]". Not a big deal in this case as enough of us have seen it and the fix is likely coming soon, but when the fix is at an unspecified time in the future, it becomes easier for junk to accumulate like this.
