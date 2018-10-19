From: "magik6k" <magik6k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ipfs not starting
Date: Fri, 19 Oct 2018 15:31:38 +0000
Message-ID: <31084.c431403278@nixpkgs.nixlore.dev>
In-Reply-To: <31084@nixpkgs.nixlore.dev>
References: <31084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31084#issuecomment-431403278
X-GitHub-Login: magik6k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try running `ldd` on migrations binary? (`/tmp/go-ipfs-migrate591262889/fs-repo-migrations`, assuming it's there)

If it's not there, can you try getting it manually from https://dist.ipfs.io/#fs-repo-migrations?
