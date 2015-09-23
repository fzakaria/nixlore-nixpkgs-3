From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x42-plugins: add xz so it can unpack itself
Date: Wed, 23 Sep 2015 15:20:56 +0000
Message-ID: <10019.c142637596@nixpkgs.nixlore.dev>
In-Reply-To: <10019@nixpkgs.nixlore.dev>
References: <10019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10019#issuecomment-142637596
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are loads of improbable things that could cause it: tar or xz failing for a random reason, or insufficient memory or drive space, or some oneshot HW failure...

The only suspicious thing left about this is that _both_ you and Hydra had the same problem.
