From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosody: added optional dependency on zlib
Date: Sun, 22 Mar 2015 22:01:43 +0000
Message-ID: <6894.c84712466@nixpkgs.nixlore.dev>
In-Reply-To: <6894@nixpkgs.nixlore.dev>
References: <6894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6894#issuecomment-84712466
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I didn't realize you set it true by default. I'd prefer `withZlib ? true` then to be "consistent" about the default then, but that's just a nitpick I can do during the merge.

I forgot to /cc maintainer @flosse.
