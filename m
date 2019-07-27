From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] memtest86-efi: backport to 19.03
Date: Sat, 27 Jul 2019 19:25:53 +0000
Message-ID: <61806.r267479645@nixpkgs.nixlore.dev>
In-Reply-To: <61806@nixpkgs.nixlore.dev>
References: <61806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61806#pullrequestreview-267479645
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Approving, though would be interested in knowing the answer of the question in my (just added) previous comment before merging. Though it looks good enough, and is a useful backport.

The libguestfs backport is non-intrusive, and the memtest86 backport isn't either. In the end a net positive for end-users that may need to test their memory.

Reviewed-by: samueldr <samueldr@users.noreply.github.com>
