From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "stack --nix" can't link postgresql-simple in recent versions of Nixpkgs
Date: Sun, 11 Sep 2016 08:27:24 +0000
Message-ID: <17575.c246168569@nixpkgs.nixlore.dev>
In-Reply-To: <17575@nixpkgs.nixlore.dev>
References: <17575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17575#issuecomment-246168569
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for checking. I noticed there have been some recent PRs in this area, so checked out revision 04e4c49 and retested. It works now! :sunflower: I have also been able to drop the library output extensions from `buildInputs`.
