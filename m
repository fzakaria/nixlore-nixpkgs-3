From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: 1.1.11 -> 1.1.15, add security patch.
Date: Thu, 26 Jan 2017 13:00:19 +0000
Message-ID: <21023.c275382726@nixpkgs.nixlore.dev>
In-Reply-To: <21023@nixpkgs.nixlore.dev>
References: <21023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21023#issuecomment-275382726
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I was mistaken my current big evaluation rebuilds compilers and binutils and all sorts of things... but only musl the once!

Was hoping I could tease out a reason for the change in terms of breakage but seems to be fine for me :).

I think the idea is that we'll provide our own cc-wrapper (or gcc-cross-wrapper) anyway and so musl shouldn't bother.

Hope that helps at least explain the history and reasoning of the change.
