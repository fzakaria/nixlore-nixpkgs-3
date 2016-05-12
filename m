From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks: do not pass missing dirs to find
Date: Thu, 12 May 2016 12:13:27 +0000
Message-ID: <15405.c218739023@nixpkgs.nixlore.dev>
In-Reply-To: <15405@nixpkgs.nixlore.dev>
References: <15405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15405#issuecomment-218739023
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively we might opt not to even run `fixupOutputHooks` on outputs that don't exist at that point, but I think this PR is a better way.
