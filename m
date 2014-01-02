From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: pull a bug work-around from Arch (i686-only ATM)
Date: Thu, 02 Jan 2014 09:29:56 +0000
Message-ID: <1446.c31443226@nixpkgs.nixlore.dev>
In-Reply-To: <1446@nixpkgs.nixlore.dev>
References: <1446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1446#issuecomment-31443226
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure this only affects i686? The patch applies to sysdeps/x86_64...

I would just drop the conditional.
