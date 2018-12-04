From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cargo segfaults on master
Date: Tue, 04 Dec 2018 16:48:09 +0000
Message-ID: <51416.c444170643@nixpkgs.nixlore.dev>
In-Reply-To: <51416@nixpkgs.nixlore.dev>
References: <51416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51416#issuecomment-444170643
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's revert libgit2, we can't have cargo segfaulting.
