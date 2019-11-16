From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vym: 2.6.11 -> 2.7.0
Date: Sat, 16 Nov 2019 07:04:17 +0000
Message-ID: <73483.c554611755@nixpkgs.nixlore.dev>
In-Reply-To: <73483@nixpkgs.nixlore.dev>
References: <73483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73483#issuecomment-554611755
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added some fixups I've apparently been sitting on since June? Anyway the first installs the vym manpage, the second fixes some strange installation into $out/vym as well as patches around hardcoded references to `/usr`.

As for the PR before those commits: please modify the commit message to adhere to the guidelines... the PR title is the right text :).  I didn't make this change to avoid force-pushing to your branch w/o discussion at least :).
